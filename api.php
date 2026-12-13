<?php
declare(strict_types=1);

require_once __DIR__ . '/includes/config.php';
require_once __DIR__ . '/includes/db.php';
require_once __DIR__ . '/includes/functions.php';
require_once __DIR__ . '/includes/auth.php';

function getUserRole(PDO $pdo, int $userId): string {
    try {
        $statement = $pdo->prepare(
            "SELECT role FROM user_roles
             WHERE user_id = :user_id
             ORDER BY CASE role WHEN 'admin' THEN 0 WHEN 'vendor' THEN 1 ELSE 2 END
             LIMIT 1"
        );
        $statement->execute(['user_id' => $userId]);
        $role = $statement->fetchColumn();
        return is_string($role) ? $role : 'user';
    } catch (PDOException $error) {
        respond(['ok' => false, 'error' => 'Account role data is unavailable. Import the updated database/setup.sql.'], 503);
    }
}

function requireUserRole(PDO $pdo, int $userId, string $requiredRole): void {
    if (getUserRole($pdo, $userId) !== $requiredRole) {
        respond(['ok' => false, 'error' => 'You do not have permission to perform this action'], 403);
    }
}

header('Content-Type: application/json; charset=utf-8');
startSecureSession();

$action = $_GET['action'] ?? '';
$method = $_SERVER['REQUEST_METHOD'] ?? 'GET';

if ($method !== 'GET' && $method !== 'POST') {
    header('Allow: GET, POST');
    respond(['ok' => false, 'error' => 'Method not allowed'], 405);
}

if ($action === 'csrf') {
    respond(['ok' => true, 'csrfToken' => csrfToken()]);
}

if ($method === 'POST') {
    requireCsrfToken();
}

if ($action === 'search-catalog') {
    if ($method !== 'GET') {
        header('Allow: GET');
        respond(['ok' => false, 'error' => 'Method not allowed'], 405);
    }

    $query = trim((string)($_GET['q'] ?? ''));
    if (mb_strlen($query) < 2) {
        respond(['ok' => false, 'error' => 'Enter at least 2 characters to search'], 422);
    }
    $query = mb_substr($query, 0, 100);
    $escapedQuery = str_replace(['!', '%', '_'], ['!!', '!%', '!_'], $query);
    $pattern = '%' . $escapedQuery . '%';

    try {
        $catalogPdo = getDatabaseConnection(appConfig()['catalog_db_name']);
    } catch (PDOException $error) {
        respond([
            'ok' => false,
            'error' => 'Recipe database unavailable. Import database/smart_eat.sql and database/catalog_seed.sql.',
        ], 503);
    }

    try {
        $statement = $catalogPdo->prepare(
            "SELECT DISTINCT r.id, r.name, r.slug, r.description, r.prep_minutes, r.cook_minutes,
                    r.servings, r.instructions, c.name AS category
             FROM recipes r
             JOIN recipe_categories c ON c.id = r.category_id
             WHERE r.is_public = 1 AND r.is_approved = 1
               AND (
                 r.name LIKE :name_pattern ESCAPE '!'
                 OR r.description LIKE :description_pattern ESCAPE '!'
                 OR EXISTS (
                   SELECT 1
                   FROM recipe_ingredients ri
                   JOIN ingredients i ON i.id = ri.ingredient_id
                   WHERE ri.recipe_id = r.id AND i.name LIKE :ingredient_pattern ESCAPE '!'
                 )
               )
             ORDER BY r.name
             LIMIT 50"
        );
        $statement->execute([
            'name_pattern' => $pattern,
            'description_pattern' => $pattern,
            'ingredient_pattern' => $pattern,
        ]);
        $recipes = $statement->fetchAll();

        if ($recipes) {
            $placeholders = [];
            $parameters = [];
            foreach ($recipes as $index => $recipe) {
                $placeholder = ':recipe_' . $index;
                $placeholders[] = $placeholder;
                $parameters['recipe_' . $index] = (int)$recipe['id'];
                $recipes[$index]['ingredients'] = [];
            }

            $ingredientStatement = $catalogPdo->prepare(
                'SELECT ri.recipe_id, i.name, ri.quantity AS qty, ri.unit
                 FROM recipe_ingredients ri
                 JOIN ingredients i ON i.id = ri.ingredient_id
                 WHERE ri.recipe_id IN (' . implode(', ', $placeholders) . ')
                 ORDER BY ri.recipe_id, i.name'
            );
            $ingredientStatement->execute($parameters);
            $ingredientsByRecipe = [];
            foreach ($ingredientStatement->fetchAll() as $ingredient) {
                $ingredientsByRecipe[(int)$ingredient['recipe_id']][] = [
                    'name' => $ingredient['name'],
                    'qty' => $ingredient['qty'],
                    'unit' => $ingredient['unit'],
                ];
            }

            foreach ($recipes as $index => $recipe) {
                $recipes[$index]['ingredients'] = $ingredientsByRecipe[(int)$recipe['id']] ?? [];
            }
        }
    } catch (PDOException $error) {
        respond([
            'ok' => false,
            'error' => 'Recipe catalog schema is missing or incomplete. Import database/smart_eat.sql and database/catalog_seed.sql.',
        ], 503);
    }
    respond(['ok' => true, 'recipes' => $recipes]);
}

try {
    $pdo = getDatabaseConnection();
} catch (PDOException $error) {
    respond([
        'ok' => false,
        'error' => 'Database unavailable. Check the XAMPP database setup and connection settings.',
    ], 500);
}

if ($action === 'register') {
    $data = body();
    $name = trim((string)($data['name'] ?? ''));
    $email = strtolower(trim((string)($data['email'] ?? '')));
    $plainPassword = (string)($data['password'] ?? '');

    if ($name === '' || mb_strlen($name) > 120 || !filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($plainPassword) < 8) {
        respond(['ok' => false, 'error' => 'Enter a name, valid email, and password of at least 8 characters'], 422);
    }

    $statement = $pdo->prepare('SELECT id FROM users WHERE email = :email');
    $statement->execute(['email' => $email]);
    if ($statement->fetch()) {
        respond(['ok' => false, 'error' => 'An account already exists for this email'], 409);
    }

    $statement = $pdo->prepare(
        'INSERT INTO users (full_name, email, password_hash) VALUES (:name, :email, :password_hash)'
    );
    $statement->execute([
        'name' => $name,
        'email' => $email,
        'password_hash' => password_hash($plainPassword, PASSWORD_DEFAULT),
    ]);

    establishAuthenticatedSession((int)$pdo->lastInsertId(), $name, $email);
    respond([
        'ok' => true,
        'user' => ['name' => $name, 'email' => $email, 'role' => 'user'],
        'csrfToken' => csrfToken(),
    ]);
}

if ($action === 'login') {
    $data = body();
    $email = strtolower(trim((string)($data['email'] ?? '')));
    $plainPassword = (string)($data['password'] ?? '');
    $statement = $pdo->prepare('SELECT id, full_name, email, password_hash FROM users WHERE email = :email');
    $statement->execute(['email' => $email]);
    $user = $statement->fetch();

    if (!$user || !password_verify($plainPassword, $user['password_hash'])) {
        respond(['ok' => false, 'error' => 'Incorrect email or password'], 401);
    }

    establishAuthenticatedSession((int)$user['id'], $user['full_name'], $user['email']);
    respond([
        'ok' => true,
        'user' => [
            'name' => $user['full_name'],
            'email' => $user['email'],
            'role' => getUserRole($pdo, (int)$user['id']),
        ],
        'csrfToken' => csrfToken(),
    ]);
}

if ($action === 'vendors') {
    try {
        $statement = $pdo->query(
            "SELECT id, business_name AS name, owner_name AS owner, phone, county, location, products, delivery
             FROM vendor_profiles
             WHERE status = 'approved'
             ORDER BY business_name"
        );
    } catch (PDOException $error) {
        respond(['ok' => false, 'error' => 'Vendor directory unavailable. Import the updated database/setup.sql.'], 503);
    }
    respond(['ok' => true, 'vendors' => $statement->fetchAll()]);
}

if ($action === 'logout') {
    respond(['ok' => true, 'csrfToken' => rotateAnonymousSession()]);
}

if ($action === 'current') {
    if (!isset($_SESSION['user_id'])) {
        respond(['ok' => true, 'user' => null]);
    }
    $statement = $pdo->prepare('SELECT limitations, medical_notes FROM users WHERE id = :id');
    $statement->execute(['id' => (int)$_SESSION['user_id']]);
    $preferences = $statement->fetch();
    $userId = (int)$_SESSION['user_id'];
    respond(['ok' => true, 'user' => [
        'name' => $_SESSION['user_name'],
        'email' => $_SESSION['user_email'],
        'role' => getUserRole($pdo, $userId),
        'limitations' => $preferences ? json_decode($preferences['limitations'] ?? '[]', true) : [],
        'medicalNotes' => $preferences['medical_notes'] ?? '',
    ]]);
}

$userId = requireAuthenticatedUser();

if ($action === 'search-recipes') {
    $query = trim((string)($_GET['q'] ?? ''));
    if (mb_strlen($query) < 2) {
        respond(['ok' => false, 'error' => 'Enter at least 2 characters to search'], 422);
    }
    $query = mb_substr($query, 0, 100);
    $escapedQuery = str_replace(['!', '%', '_'], ['!!', '!%', '!_'], $query);
    $pattern = '%' . $escapedQuery . '%';
    $statement = $pdo->prepare(
        "SELECT id, title, recipe_data, created_at
         FROM saved_recipes
         WHERE user_id = :user_id
           AND (title LIKE :title_pattern ESCAPE '!' OR CAST(recipe_data AS CHAR) LIKE :data_pattern ESCAPE '!')
         ORDER BY created_at DESC
         LIMIT 50"
    );
    $statement->execute([
        'user_id' => $userId,
        'title_pattern' => $pattern,
        'data_pattern' => $pattern,
    ]);
    respond(['ok' => true, 'recipes' => $statement->fetchAll()]);
}

if ($action === 'inventory') {
    $statement = $pdo->prepare(
        'SELECT id, ingredient_id, quantity, unit, expires_on, note, created_at
         FROM pantry_items
         WHERE user_id = :user_id
         ORDER BY expires_on IS NULL, expires_on, ingredient_id'
    );
    $statement->execute(['user_id' => $userId]);
    respond(['ok' => true, 'items' => $statement->fetchAll()]);
}

if ($action === 'save-inventory-item') {
    $data = body();
    $ingredientId = strtolower(trim((string)($data['ingredientId'] ?? '')));
    $quantity = $data['quantity'] ?? null;
    $unit = trim((string)($data['unit'] ?? ''));
    $expiresOn = trim((string)($data['expiresOn'] ?? ''));
    $note = mb_substr(trim((string)($data['note'] ?? '')), 0, 255);

    if (!preg_match('/^[a-z0-9_]{1,60}$/', $ingredientId) ||
        !is_numeric($quantity) || !is_finite((float)$quantity) ||
        (float)$quantity <= 0 || (float)$quantity > 100000 ||
        $unit === '' || mb_strlen($unit) > 40) {
        respond(['ok' => false, 'error' => 'Enter a valid pantry ingredient, quantity, and unit'], 422);
    }

    $expiryDate = null;
    if ($expiresOn !== '') {
        $parsedDate = DateTime::createFromFormat('!Y-m-d', $expiresOn);
        if (!$parsedDate || $parsedDate->format('Y-m-d') !== $expiresOn) {
            respond(['ok' => false, 'error' => 'Enter a valid expiry date'], 422);
        }
        $expiryDate = $expiresOn;
    }

    $statement = $pdo->prepare(
        'INSERT INTO pantry_items (user_id, ingredient_id, quantity, unit, expires_on, note)
         VALUES (:user_id, :ingredient_id, :quantity, :unit, :expires_on, :note)'
    );
    $statement->execute([
        'user_id' => $userId,
        'ingredient_id' => $ingredientId,
        'quantity' => (float)$quantity,
        'unit' => $unit,
        'expires_on' => $expiryDate,
        'note' => $note,
    ]);
    respond(['ok' => true, 'id' => (int)$pdo->lastInsertId()]);
}

if ($action === 'delete-inventory-item') {
    $data = body();
    $itemId = filter_var($data['id'] ?? null, FILTER_VALIDATE_INT);
    if ($itemId === false || $itemId === null || $itemId < 1) {
        respond(['ok' => false, 'error' => 'Select a valid pantry item'], 422);
    }

    $statement = $pdo->prepare('DELETE FROM pantry_items WHERE id = :id AND user_id = :user_id');
    $statement->execute(['id' => $itemId, 'user_id' => $userId]);
    if ($statement->rowCount() !== 1) {
        respond(['ok' => false, 'error' => 'Pantry item not found'], 404);
    }
    respond(['ok' => true]);
}

if ($action === 'register-vendor') {
    $data = body();
    $businessName = trim((string)($data['businessName'] ?? ''));
    $ownerName = trim((string)($data['ownerName'] ?? ''));
    $phone = trim((string)($data['phone'] ?? ''));
    $county = trim((string)($data['county'] ?? ''));
    $location = trim((string)($data['location'] ?? ''));
    $products = trim((string)($data['products'] ?? ''));
    $delivery = (string)($data['delivery'] ?? 'no');

    if ($businessName === '' || mb_strlen($businessName) > 160 ||
        $ownerName === '' || mb_strlen($ownerName) > 120 ||
        $phone === '' || mb_strlen($phone) > 30 ||
        $county === '' || mb_strlen($county) > 80 ||
        $location === '' || mb_strlen($location) > 160 ||
        $products === '' || mb_strlen($products) > 5000 ||
        !in_array($delivery, ['yes', 'no', 'limited'], true)) {
        respond(['ok' => false, 'error' => 'Complete all vendor details using valid values'], 422);
    }

    $statement = $pdo->prepare('SELECT id FROM vendor_profiles WHERE user_id = :user_id');
    $statement->execute(['user_id' => $userId]);
    if ($statement->fetch()) {
        respond(['ok' => false, 'error' => 'Your account already has a vendor application'], 409);
    }

    $pdo->beginTransaction();
    $statement = $pdo->prepare(
        "INSERT INTO vendor_profiles
          (user_id, business_name, owner_name, phone, county, location, products, delivery, status)
         VALUES
          (:user_id, :business_name, :owner_name, :phone, :county, :location, :products, :delivery, 'pending')"
    );
    $statement->execute([
        'user_id' => $userId,
        'business_name' => $businessName,
        'owner_name' => $ownerName,
        'phone' => $phone,
        'county' => $county,
        'location' => $location,
        'products' => $products,
        'delivery' => $delivery,
    ]);
    $statement = $pdo->prepare('INSERT IGNORE INTO user_roles (user_id, role) VALUES (:user_id, :role)');
    $statement->execute(['user_id' => $userId, 'role' => 'vendor']);
    $pdo->commit();
    respond(['ok' => true, 'message' => 'Vendor application submitted for administrator review']);
}

if ($action === 'place-order') {
    $data = body();
    $vendorId = filter_var($data['vendorId'] ?? null, FILTER_VALIDATE_INT);
    $items = $data['items'] ?? null;
    if ($vendorId === false || $vendorId === null || $vendorId < 1 ||
        !is_array($items) || count($items) < 1 || count($items) > 100) {
        respond(['ok' => false, 'error' => 'Select an approved vendor and valid shopping items'], 422);
    }

    $vendorStatement = $pdo->prepare(
        "SELECT id FROM vendor_profiles WHERE id = :id AND status = 'approved'"
    );
    $vendorStatement->execute(['id' => $vendorId]);
    if (!$vendorStatement->fetch()) {
        respond(['ok' => false, 'error' => 'This vendor is not available for orders'], 404);
    }

    $orderItems = [];
    $total = 0.0;
    foreach ($items as $item) {
        if (!is_array($item)) {
            respond(['ok' => false, 'error' => 'Shopping list contains an invalid item'], 422);
        }
        $name = trim((string)($item['name'] ?? ''));
        $unit = trim((string)($item['unit'] ?? ''));
        $quantity = $item['qty'] ?? null;
        $unitPrice = $item['unitPrice'] ?? null;
        if ($name === '' || mb_strlen($name) > 160 || $unit === '' || mb_strlen($unit) > 40 ||
            !is_numeric($quantity) || !is_finite((float)$quantity) ||
            (float)$quantity <= 0 || (float)$quantity > 100000 ||
            !is_numeric($unitPrice) || !is_finite((float)$unitPrice) ||
            (float)$unitPrice < 0 || (float)$unitPrice > 1000000) {
            respond(['ok' => false, 'error' => 'Shopping list contains an invalid quantity or price'], 422);
        }
        $lineTotal = round((float)$quantity * (float)$unitPrice, 2);
        $total += $lineTotal;
        $orderItems[] = [
            'name' => $name,
            'quantity' => (float)$quantity,
            'unit' => $unit,
            'estimated_unit_price' => (float)$unitPrice,
            'estimated_total' => $lineTotal,
        ];
    }

    $statement = $pdo->prepare(
        'INSERT INTO vendor_orders (buyer_user_id, vendor_profile_id, items_data, total_amount)
         VALUES (:buyer_user_id, :vendor_profile_id, :items_data, :total_amount)'
    );
    $statement->execute([
        'buyer_user_id' => $userId,
        'vendor_profile_id' => $vendorId,
        'items_data' => json_encode($orderItems, JSON_INVALID_UTF8_SUBSTITUTE),
        'total_amount' => $total,
    ]);
    respond([
        'ok' => true,
        'id' => (int)$pdo->lastInsertId(),
        'total' => $total,
        'message' => 'Order request saved. Contact the vendor to confirm availability and final prices; no payment was taken.',
    ]);
}

if ($action === 'my-orders') {
    $statement = $pdo->prepare(
        'SELECT o.id, o.items_data, o.total_amount, o.status, o.created_at, v.business_name AS vendor_name, v.phone
         FROM vendor_orders o
         JOIN vendor_profiles v ON v.id = o.vendor_profile_id
         WHERE o.buyer_user_id = :user_id
         ORDER BY o.created_at DESC
         LIMIT 100'
    );
    $statement->execute(['user_id' => $userId]);
    respond(['ok' => true, 'orders' => $statement->fetchAll()]);
}

if ($action === 'vendor-orders') {
    requireUserRole($pdo, $userId, 'vendor');
    $profileStatement = $pdo->prepare('SELECT id, status FROM vendor_profiles WHERE user_id = :user_id');
    $profileStatement->execute(['user_id' => $userId]);
    $profile = $profileStatement->fetch();
    if (!$profile) {
        respond(['ok' => false, 'error' => 'Vendor profile not found'], 404);
    }
    if ($profile['status'] !== 'approved') {
        respond(['ok' => false, 'error' => 'Vendor tools are available after administrator approval'], 403);
    }
    $statement = $pdo->prepare(
        'SELECT id, buyer_user_id, items_data, total_amount, status, created_at
         FROM vendor_orders
         WHERE vendor_profile_id = :vendor_id
         ORDER BY created_at DESC
         LIMIT 100'
    );
    $statement->execute(['vendor_id' => (int)$profile['id']]);
    respond(['ok' => true, 'orders' => $statement->fetchAll()]);
}

if ($action === 'update-vendor-order') {
    requireUserRole($pdo, $userId, 'vendor');
    $data = body();
    $orderId = filter_var($data['orderId'] ?? null, FILTER_VALIDATE_INT);
    $status = (string)($data['status'] ?? '');
    if ($orderId === false || $orderId === null || $orderId < 1 ||
        !in_array($status, ['accepted', 'preparing', 'ready', 'completed', 'cancelled'], true)) {
        respond(['ok' => false, 'error' => 'Select a valid order and status'], 422);
    }

    $statement = $pdo->prepare(
        "SELECT o.status
         FROM vendor_orders o
         JOIN vendor_profiles v ON v.id = o.vendor_profile_id
         WHERE o.id = :order_id AND v.user_id = :user_id AND v.status = 'approved'"
    );
    $statement->execute(['order_id' => $orderId, 'user_id' => $userId]);
    $currentStatus = $statement->fetchColumn();
    if (!is_string($currentStatus)) {
        respond(['ok' => false, 'error' => 'Order not found'], 404);
    }
    if ($currentStatus === $status) {
        respond(['ok' => true]);
    }
    $allowedTransitions = [
        'pending' => ['accepted', 'cancelled'],
        'accepted' => ['preparing', 'cancelled'],
        'preparing' => ['ready', 'cancelled'],
        'ready' => ['completed', 'cancelled'],
        'completed' => [],
        'cancelled' => [],
    ];
    if (!in_array($status, $allowedTransitions[$currentStatus] ?? [], true)) {
        respond(['ok' => false, 'error' => 'That order status transition is not allowed'], 409);
    }

    $statement = $pdo->prepare(
        "UPDATE vendor_orders o
         JOIN vendor_profiles v ON v.id = o.vendor_profile_id
         SET o.status = :status
         WHERE o.id = :order_id AND v.user_id = :user_id AND v.status = 'approved'"
    );
    $statement->execute(['status' => $status, 'order_id' => $orderId, 'user_id' => $userId]);
    respond(['ok' => true]);
}

if ($action === 'admin-dashboard') {
    requireUserRole($pdo, $userId, 'admin');
    $users = (int)$pdo->query('SELECT COUNT(*) FROM users')->fetchColumn();
    $pendingVendors = (int)$pdo->query("SELECT COUNT(*) FROM vendor_profiles WHERE status = 'pending'")->fetchColumn();
    $approvedVendors = (int)$pdo->query("SELECT COUNT(*) FROM vendor_profiles WHERE status = 'approved'")->fetchColumn();
    $orders = (int)$pdo->query('SELECT COUNT(*) FROM vendor_orders')->fetchColumn();
    respond(['ok' => true, 'summary' => [
        'users' => $users,
        'pendingVendors' => $pendingVendors,
        'approvedVendors' => $approvedVendors,
        'orders' => $orders,
    ]]);
}

if ($action === 'admin-vendors') {
    requireUserRole($pdo, $userId, 'admin');
    $statement = $pdo->query(
        'SELECT id, user_id, business_name, owner_name, phone, county, location, products, delivery, status, created_at
         FROM vendor_profiles
         ORDER BY created_at DESC'
    );
    respond(['ok' => true, 'vendors' => $statement->fetchAll()]);
}

if ($action === 'review-vendor') {
    requireUserRole($pdo, $userId, 'admin');
    $data = body();
    $vendorId = filter_var($data['vendorId'] ?? null, FILTER_VALIDATE_INT);
    $status = (string)($data['status'] ?? '');
    if ($vendorId === false || $vendorId === null || $vendorId < 1 ||
        !in_array($status, ['approved', 'rejected'], true)) {
        respond(['ok' => false, 'error' => 'Select a valid vendor and review decision'], 422);
    }
    $statement = $pdo->prepare('UPDATE vendor_profiles SET status = :status WHERE id = :id');
    $statement->execute(['status' => $status, 'id' => $vendorId]);
    $exists = $pdo->prepare('SELECT id FROM vendor_profiles WHERE id = :id');
    $exists->execute(['id' => $vendorId]);
    if (!$exists->fetch()) {
        respond(['ok' => false, 'error' => 'Vendor application not found'], 404);
    }
    respond(['ok' => true]);
}

if ($action === 'preferences') {
    $data = body();
    $limitations = array_values(array_filter((array)($data['limitations'] ?? []), 'is_string'));
    $notes = mb_substr(trim((string)($data['notes'] ?? '')), 0, 5000);
    $statement = $pdo->prepare('UPDATE users SET limitations = :limitations, medical_notes = :notes WHERE id = :id');
    $statement->execute([
        'limitations' => json_encode(array_slice($limitations, 0, 20), JSON_INVALID_UTF8_SUBSTITUTE),
        'notes' => $notes,
        'id' => $userId,
    ]);
    respond(['ok' => true]);
}

if ($action === 'save-plan') {
    $data = body();
    $title = mb_substr(trim((string)($data['title'] ?? 'Weekly meal plan')) ?: 'Weekly meal plan', 0, 160);
    $statement = $pdo->prepare(
        'INSERT INTO saved_plans (user_id, title, plan_data, budget, people, market) VALUES (:user_id, :title, :plan_data, :budget, :people, :market)'
    );
    $statement->execute([
        'user_id' => $userId,
        'title' => $title,
        'plan_data' => json_encode($data['plan'] ?? [], JSON_INVALID_UTF8_SUBSTITUTE),
        'budget' => max(0, (float)($data['budget'] ?? 0)),
        'people' => max(1, (int)($data['people'] ?? 1)),
        'market' => mb_substr((string)($data['market'] ?? 'mixed'), 0, 30),
    ]);
    respond(['ok' => true, 'id' => (int)$pdo->lastInsertId()]);
}

if ($action === 'save-recipe') {
    $data = body();
    $recipe = $data['recipe'] ?? null;
    if (!is_array($recipe) || empty($recipe['name']) || !is_array($recipe['ingredients'] ?? null)) {
        respond(['ok' => false, 'error' => 'Invalid recipe'], 422);
    }
    $statement = $pdo->prepare(
        'INSERT INTO saved_recipes (user_id, title, recipe_data) VALUES (:user_id, :title, :recipe_data)'
    );
    $statement->execute([
        'user_id' => $userId,
        'title' => mb_substr(trim((string)$recipe['name']), 0, 160),
        'recipe_data' => json_encode($recipe, JSON_INVALID_UTF8_SUBSTITUTE),
    ]);
    respond(['ok' => true, 'id' => (int)$pdo->lastInsertId()]);
}

if ($action === 'save-shopping') {
    $data = body();
    $title = mb_substr(trim((string)($data['title'] ?? 'Weekly shopping list')) ?: 'Weekly shopping list', 0, 160);
    $statement = $pdo->prepare(
        'INSERT INTO shopping_lists (user_id, title, list_data, budget) VALUES (:user_id, :title, :list_data, :budget)'
    );
    $statement->execute([
        'user_id' => $userId,
        'title' => $title,
        'list_data' => json_encode($data['list'] ?? [], JSON_INVALID_UTF8_SUBSTITUTE),
        'budget' => max(0, (float)($data['budget'] ?? 0)),
    ]);
    respond(['ok' => true, 'id' => (int)$pdo->lastInsertId()]);
}

if ($action === 'saved') {
    $recipes = $pdo->prepare('SELECT id, title, recipe_data, created_at FROM saved_recipes WHERE user_id = :id ORDER BY created_at DESC');
    $recipes->execute(['id' => $userId]);
    $plans = $pdo->prepare('SELECT id, title, plan_data, budget, people, market, created_at FROM saved_plans WHERE user_id = :id ORDER BY created_at DESC');
    $plans->execute(['id' => $userId]);
    $shopping = $pdo->prepare('SELECT id, title, list_data, budget, created_at FROM shopping_lists WHERE user_id = :id ORDER BY created_at DESC');
    $shopping->execute(['id' => $userId]);
    respond([
        'ok' => true,
        'recipes' => $recipes->fetchAll(),
        'plans' => $plans->fetchAll(),
        'shoppingLists' => $shopping->fetchAll(),
    ]);
}

respond(['ok' => false, 'error' => 'Unknown action'], 404);
