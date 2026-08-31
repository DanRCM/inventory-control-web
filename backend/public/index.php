<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, GET, PUT, DELETE, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization, X-Requested-With");

// Manejar preflight CORS (OPTIONS)
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

header("Content-Type: application/json; charset=UTF-8");

include_once '../config/database.php';
include_once '../models/InventarioModel.php';
include_once '../utils/response.php'; // Incluimos el nuevo helper

$uri = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
$method = $_SERVER['REQUEST_METHOD'];

$database = new Database();
$db = $database->getConnection();
$inventario = new InventarioModel($db);

// Leer body JSON si existe
$data = json_decode(file_get_contents("php://input"), true);

// Enrutador Principal
switch ($uri) {

    // ==========================================
    // RUTAS DE SOFÍA
    // ==========================================
    case '/api/catalogo':
        if ($method == 'GET') {
            $productos = $inventario->getCatalogo();
            Response::send(200, "success", "Catálogo recuperado", $productos);
        } elseif ($method == 'POST') {
            if(!empty($data['codigo']) && !empty($data['nombre']) && isset($data['precio']) && !empty($data['ubicacion'])) {
                try {
                    $id = $inventario->crearProducto($data);
                    Response::send(201, "success", "Producto creado correctamente.", ["id" => $id]);
                } catch (Exception $e) {
                    Response::send(400, "error", $e->getMessage());
                }
            } else {
                Response::send(400, "error", "Faltan campos obligatorios (codigo, nombre, precio, ubicacion).");
            }
        } elseif ($method == 'PUT') {
            if(!empty($data['id']) && !empty($data['codigo']) && !empty($data['nombre']) && !empty($data['ubicacion'])) {
                try {
                    $inventario->actualizarProducto($data['id'], $data);
                    Response::send(200, "success", "Producto actualizado correctamente.");
                } catch (Exception $e) {
                    Response::send(400, "error", $e->getMessage());
                }
            } else {
                Response::send(400, "error", "Faltan datos para actualizar el producto (id, codigo, nombre, ubicacion).");
            }
        } elseif ($method == 'DELETE') {
            $id = $_GET['id'] ?? $data['id'] ?? null;
            if($id) {
                try {
                    $inventario->eliminarProducto($id);
                    Response::send(200, "success", "Producto eliminado correctamente.");
                } catch (Exception $e) {
                    Response::send(400, "error", $e->getMessage());
                }
            } else {
                Response::send(400, "error", "Se requiere el ID del producto para eliminar.");
            }
        }
        break;

    case '/api/ventas':
        if ($method == 'POST') {
            if(!empty($data['items']) && !empty($data['responsable'])) {
                try {
                    $inventario->registrarVenta($data['items'], $data['responsable']);
                    Response::send(201, "success", "Venta registrada y stock actualizado.");
                } catch (Exception $e) {
                    Response::send(400, "error", $e->getMessage());
                }
            } else {
                Response::send(400, "error", "Faltan datos (items o responsable).");
            }
        }
        break;

    // ==========================================
    // RUTAS DE DANIEL
    // ==========================================
    case '/api/ingresos':
        if ($method == 'POST') {
            if(!empty($data['items']) && !empty($data['responsable'])) {
                try {
                    $inventario->registrarIngreso($data['items'], $data['responsable']);
                    Response::send(201, "success", "Ingreso registrado y stock sumado.");
                } catch (Exception $e) {
                    Response::send(400, "error", $e->getMessage());
                }
            } else {
                Response::send(400, "error", "Faltan datos (items o responsable).");
            }
        }
        break;

    // ==========================================
    // RUTAS DE ALEXANDER
    // ==========================================
    case '/api/kardex':
        if ($method == 'GET') {
            if(isset($_GET['producto_id'])) {
                $historial = $inventario->getKardex($_GET['producto_id']);
                Response::send(200, "success", "Historial recuperado", $historial);
            } else {
                Response::send(400, "error", "Se requiere el producto_id por URL.");
            }
        }
        break;

    case '/api/ajustes':
        if ($method == 'POST') {
            if(isset($data['producto_id']) && isset($data['cantidad']) && !empty($data['responsable'])) {
                try {
                    $inventario->registrarAjuste($data['producto_id'], $data['cantidad'], $data['responsable']);
                    Response::send(201, "success", "Ajuste manual aplicado al stock.");
                } catch (Exception $e) {
                    Response::send(400, "error", $e->getMessage());
                }
            } else {
                Response::send(400, "error", "Faltan datos para el ajuste.");
            }
        }
        break;

    case '/api/dashboard/actividad':
        if ($method == 'GET') {
            $movimientos = $inventario->getUltimosMovimientos(10);
            Response::send(200, "success", "Últimos movimientos recuperados", $movimientos);
        }
        break;

    // Ruta por defecto
    default:
        Response::send(404, "error", "Ruta no encontrada.");
        break;
}
?>