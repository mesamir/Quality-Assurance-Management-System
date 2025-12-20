<?php
require_once 'config/config.php';

// Simple routing
$request_method = $_SERVER['REQUEST_METHOD'];
$request_uri = $_SERVER['REQUEST_URI'];
$base_path = '/qams/backend/';

// Remove base path from URI
$uri = str_replace($base_path, '', $request_uri);
$uri_parts = explode('?', $uri);
$endpoint = $uri_parts[0];
$endpoint_parts = explode('/', $endpoint);

// Route the request
switch($endpoint_parts[0]) {
    case 'api':
        require_once 'api/router.php';
        break;
    case '':
        echo json_encode([
            'message' => 'QAMS Backend API',
            'version' => '1.0.0',
            'endpoints' => [
                '/api/auth/login',
                '/api/projects',
                '/api/test-cases',
                '/api/defects'
            ]
        ]);
        break;
    default:
        apiResponse(false, 'Endpoint not found', null, 404);
        break;
}
?>