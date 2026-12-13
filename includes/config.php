<?php
declare(strict_types=1);

function configValue(string $key, string $default): string {
    $value = getenv($key);
    return $value === false ? $default : $value;
}

function appConfig(): array {
    return [
        'db_host' => configValue('SMART_EAT_DB_HOST', '127.0.0.1'),
        'db_port' => configValue('SMART_EAT_DB_PORT', '3306'),
        'db_name' => configValue('SMART_EAT_DB_NAME', 'tupikesmart'),
        'catalog_db_name' => configValue('SMART_EAT_CATALOG_DB_NAME', 'smart_eat'),
        'db_user' => configValue('SMART_EAT_DB_USER', 'root'),
        'db_password' => configValue('SMART_EAT_DB_PASSWORD', ''),
    ];
}
