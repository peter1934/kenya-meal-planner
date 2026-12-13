<?php
declare(strict_types=1);

function body(): array {
    try {
        $data = json_decode(file_get_contents('php://input'), true, 512, JSON_THROW_ON_ERROR);
    } catch (JsonException $error) {
        respond(['ok' => false, 'error' => 'Request body must contain valid JSON'], 400);
    }

    if (!is_array($data)) {
        respond(['ok' => false, 'error' => 'Request body must be a JSON object'], 400);
    }
    return $data;
}

function respond(array $data, int $status = 200): void {
    http_response_code($status);
    echo json_encode($data, JSON_INVALID_UTF8_SUBSTITUTE);
    exit;
}
