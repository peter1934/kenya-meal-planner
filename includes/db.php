<?php
declare(strict_types=1);

function getDatabaseConnection(?string $databaseName = null): PDO {
    static $connections = [];
    $config = appConfig();
    if ($databaseName !== null) {
        $config['db_name'] = $databaseName;
    }
    $connectionKey = implode('|', [
        $config['db_host'],
        $config['db_port'],
        $config['db_name'],
        $config['db_user'],
    ]);
    if (isset($connections[$connectionKey])) {
        return $connections[$connectionKey];
    }

    $dsn = sprintf(
        'mysql:host=%s;port=%s;dbname=%s;charset=utf8mb4',
        $config['db_host'],
        $config['db_port'],
        $config['db_name']
    );
    $pdo = new PDO($dsn, $config['db_user'], $config['db_password'], [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
    ]);

    $connections[$connectionKey] = $pdo;
    return $connections[$connectionKey];
}
