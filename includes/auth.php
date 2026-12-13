<?php
declare(strict_types=1);

function startSecureSession(): void {
    if (session_status() !== PHP_SESSION_ACTIVE) {
        ini_set('session.use_strict_mode', '1');
        ini_set('session.use_only_cookies', '1');
        ini_set('session.cookie_httponly', '1');

        $secureCookie = isset($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off';
        session_set_cookie_params([
            'lifetime' => 0,
            'path' => '/',
            'secure' => $secureCookie,
            'httponly' => true,
            'samesite' => 'Lax',
        ]);
        session_start();
    }

    if (!isset($_SESSION['csrf_token'])) {
        $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
    }
}

function csrfToken(): string {
    return (string)$_SESSION['csrf_token'];
}

function requireCsrfToken(): void {
    $provided = $_SERVER['HTTP_X_CSRF_TOKEN'] ?? '';
    if (!is_string($provided) || !hash_equals(csrfToken(), $provided)) {
        respond(['ok' => false, 'error' => 'Request verification failed. Refresh the page and try again.'], 419);
    }
}

function establishAuthenticatedSession(int $userId, string $name, string $email): void {
    session_regenerate_id(true);
    $_SESSION['user_id'] = $userId;
    $_SESSION['user_name'] = $name;
    $_SESSION['user_email'] = $email;
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}

function requireAuthenticatedUser(): int {
    if (!isset($_SESSION['user_id'])) {
        respond(['ok' => false, 'error' => 'Please login first'], 401);
    }
    return (int)$_SESSION['user_id'];
}

function rotateAnonymousSession(): string {
    $_SESSION = [];
    session_regenerate_id(true);
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
    return csrfToken();
}
