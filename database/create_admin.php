<?php
declare(strict_types=1);

if (PHP_SAPI !== 'cli') {
    http_response_code(404);
    exit;
}

require_once __DIR__ . '/../includes/config.php';
require_once __DIR__ . '/../includes/db.php';

$name = trim((string)getenv('SMART_EAT_ADMIN_NAME'));
$email = strtolower(trim((string)getenv('SMART_EAT_ADMIN_EMAIL')));
$password = (string)getenv('SMART_EAT_ADMIN_PASSWORD');

if ($name === '' || !filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($password) < 12) {
    fwrite(STDERR, "Set SMART_EAT_ADMIN_NAME, SMART_EAT_ADMIN_EMAIL, and a password of at least 12 characters.\n");
    exit(1);
}

try {
    $pdo = getDatabaseConnection();
    $statement = $pdo->prepare('SELECT id FROM users WHERE email = :email');
    $statement->execute(['email' => $email]);
    $user = $statement->fetch();
    $pdo->beginTransaction();
    if ($user) {
        $userId = (int)$user['id'];
    } else {
        $statement = $pdo->prepare(
            'INSERT INTO users (full_name, email, password_hash) VALUES (:name, :email, :password_hash)'
        );
        $statement->execute([
            'name' => $name,
            'email' => $email,
            'password_hash' => password_hash($password, PASSWORD_DEFAULT),
        ]);
        $userId = (int)$pdo->lastInsertId();
    }

    $statement = $pdo->prepare(
        'INSERT IGNORE INTO user_roles (user_id, role) VALUES (:user_id, :role)'
    );
    $statement->execute(['user_id' => $userId, 'role' => 'admin']);
    $pdo->commit();
    fwrite(STDOUT, $user ? "Existing account granted administrator access.\n" : "Administrator account created.\n");
} catch (PDOException $error) {
    if (isset($pdo) && $pdo instanceof PDO && $pdo->inTransaction()) {
        $pdo->rollBack();
    }
    fwrite(STDERR, "Could not create the administrator account: {$error->getMessage()}\n");
    exit(1);
}
