<?php
/**
 * Persona 3 Compendium - PHP REST API
 * Handles CRUD operations for custom personas
 */

// CORS headers for Flutter web
header('Content-Type: application/json; charset=utf-8');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization, X-Requested-With');
header('Access-Control-Max-Age: 86400');

// Handle preflight requests
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

// Data file path
$dataDir = __DIR__ . '/data';
$dataFile = $dataDir . '/personas.json';

// Ensure data directory exists
if (!file_exists($dataDir)) {
    mkdir($dataDir, 0755, true);
}

// Initialize data file if not exists
if (!file_exists($dataFile)) {
    file_put_contents($dataFile, json_encode([], JSON_PRETTY_PRINT));
}

/**
 * Get all personas from JSON file
 */
function getPersonas(): array {
    global $dataFile;
    $content = file_get_contents($dataFile);
    $data = json_decode($content, true);
    return is_array($data) ? $data : [];
}

/**
 * Save personas to JSON file
 */
function savePersonas(array $personas): bool {
    global $dataFile;
    $json = json_encode($personas, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE);
    return file_put_contents($dataFile, $json) !== false;
}

/**
 * Generate unique ID
 */
function generateId(): int {
    return (int)(microtime(true) * 1000);
}

// Route handling
$method = $_SERVER['REQUEST_METHOD'];

try {
    switch ($method) {
        case 'GET':
            // List all personas
            $personas = getPersonas();
            echo json_encode($personas);
            break;

        case 'POST':
            // Create new persona
            $input = file_get_contents('php://input');
            $persona = json_decode($input, true);

            if ($persona === null) {
                http_response_code(400);
                echo json_encode(['error' => 'Invalid JSON data']);
                break;
            }

            // Validate required fields
            if (empty($persona['name']) || empty($persona['arcana'])) {
                http_response_code(400);
                echo json_encode(['error' => 'Name and arcana are required']);
                break;
            }

            // Ensure ID exists
            if (!isset($persona['id']) || $persona['id'] === 0) {
                $persona['id'] = generateId();
            }

            // Add timestamp
            $persona['created_at'] = date('Y-m-d H:i:s');

            // Save to file
            $personas = getPersonas();
            $personas[] = $persona;
            
            if (savePersonas($personas)) {
                http_response_code(201);
                echo json_encode([
                    'success' => true,
                    'message' => 'Persona created successfully',
                    'persona' => $persona
                ]);
            } else {
                http_response_code(500);
                echo json_encode(['error' => 'Failed to save persona']);
            }
            break;

        case 'DELETE':
            // Delete persona by ID
            $id = isset($_GET['id']) ? (int)$_GET['id'] : 0;
            
            if ($id === 0) {
                http_response_code(400);
                echo json_encode(['error' => 'ID is required']);
                break;
            }

            $personas = getPersonas();
            $filtered = array_filter($personas, fn($p) => $p['id'] !== $id);
            
            if (count($filtered) === count($personas)) {
                http_response_code(404);
                echo json_encode(['error' => 'Persona not found']);
                break;
            }

            if (savePersonas(array_values($filtered))) {
                echo json_encode(['success' => true, 'message' => 'Persona deleted']);
            } else {
                http_response_code(500);
                echo json_encode(['error' => 'Failed to delete persona']);
            }
            break;

        default:
            http_response_code(405);
            echo json_encode(['error' => 'Method not allowed']);
    }
} catch (Exception $e) {
    http_response_code(500);
    echo json_encode(['error' => $e->getMessage()]);
}
