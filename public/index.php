<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Methods: POST, GET, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

include_once '../config/database.php';
include_once '../models/InventarioModel.php';

$uri = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
$method = $_SERVER['REQUEST_METHOD'];

// Instanciar BD y Modelo
$database = new Database();
$db = $database->getConnection();
$inventario = new InventarioModel($db);

// Enrutador muy básico
if ($uri == '/api/ventas' && $method == 'POST') {
    // Leer el JSON entrante
    $data = json_decode(file_get_contents("php://input"), true);

    if(!empty($data['items']) && !empty($data['responsable'])) {
        try {
            $inventario->registrarVenta($data['items'], $data['responsable']);
            http_response_code(201);
            echo json_encode(["message" => "Venta registrada y stock actualizado correctamente."]);
        } catch (Exception $e) {
            http_response_code(400);
            echo json_encode(["error" => $e->getMessage()]);
        }
    } else {
        http_response_code(400);
        echo json_encode(["message" => "Datos incompletos. Se requieren items y responsable."]);
    }
} else {
    http_response_code(404);
    echo json_encode(["message" => "Ruta no encontrada."]);
}
?>