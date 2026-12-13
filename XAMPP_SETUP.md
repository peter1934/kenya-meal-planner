# XAMPP setup

1. Start Apache and MySQL in the XAMPP Control Panel.
2. Open `http://localhost/phpmyadmin`.
3. Import `database/setup.sql` for the active account and pantry API.
4. Import `database/smart_eat.sql` to create the normalized recipe and marketplace schema.
5. From the project root, run `node database/generate_catalog_seed.js`, then import the generated `database/catalog_seed.sql`.
6. Move or copy this project folder into `C:\xampp\htdocs\kenya-meal-planner`.
7. Open `http://localhost/kenya-meal-planner/`.

The existing account and pantry API uses the legacy `tupikesmart` database, while database recipe search reads the normalized `smart_eat` catalog. Both use MySQL user `root` and an empty password by default. Connection settings are read from `SMART_EAT_DB_HOST`, `SMART_EAT_DB_PORT`, `SMART_EAT_DB_NAME`, `SMART_EAT_CATALOG_DB_NAME`, `SMART_EAT_DB_USER`, and `SMART_EAT_DB_PASSWORD`; unset defaults are `127.0.0.1`, `3306`, `tupikesmart`, `smart_eat`, `root`, and an empty password. Configure environment variables for the Apache/PHP process and restart Apache after changing them.

Accounts, preferences, saved recipes, meal plans, shopping lists, pantry records, vendor applications, and simulated order requests are stored in MySQL. Passwords are hashed with PHP's `password_hash()`. The avoid-list filters recipe ingredients by text match only; it is not medical advice or a diagnosis. If you already created `tupikesmart`, import the updated `database/setup.sql` to add the pantry, role, vendor, and order tables.

The planner assumes each child needs half an adult serving. Plan duration (3, 7, or 14 days) and meal count (2 or 3 per day) are configurable; the entered budget applies to the whole selected plan. Logged-in pantry quantities are subtracted from shopping needs when the saved unit matches the recipe unit; checked pantry ingredients are still treated as fully available. It only generates a plan when its estimated shopping list fits the entered budget. Market prices are demo estimates and may differ from actual prices.

Recipe Search can search the Kenyan recipe collection and, when logged in through XAMPP, recipes saved in the account database. Web searches open Google results in a separate tab.

## Normalized database foundation

`database/smart_eat.sql` creates the normalized Smart Eat schema, including profiles, dietary tags, recipes and ingredients, plans, shopping lists, pantry inventory, vendors, orders, reviews, and notifications. `database/generate_catalog_seed.js` generates a repeatable seed from the JavaScript recipe and ingredient catalog. Seeded recipe entries currently contain ingredient lists and descriptions, but their full cooking instructions still need editorial review. The active account and saved-data API continues to use the legacy tables in `tupikesmart`; do not change `SMART_EAT_DB_NAME` to `smart_eat`. Database recipe search uses `SMART_EAT_CATALOG_DB_NAME` and defaults to `smart_eat`.

To initialize the recipe catalog, import `database/smart_eat.sql`, run `node database/generate_catalog_seed.js` from the project root, and then import the generated `database/catalog_seed.sql`. To create an administrator for the active app, run `database/create_admin.php` from PowerShell with `SMART_EAT_ADMIN_NAME`, `SMART_EAT_ADMIN_EMAIL`, and `SMART_EAT_ADMIN_PASSWORD` set. The script uses `SMART_EAT_DB_NAME` (default `tupikesmart`), grants the admin role to the matching account, and requires a password of at least 12 characters. It is CLI-only and will not reset an existing account's password.

The API uses a session-bound CSRF token for POST requests. The browser obtains it from `api.php?action=csrf` and submits it in the `X-CSRF-Token` header; no manual token setup is needed.

Run the focused planner and inventory checks with `node --test tests/planner.test.js`.
