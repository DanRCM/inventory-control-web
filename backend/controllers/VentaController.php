<?php
require_once '../models/InventarioModel.php';

class VentaController {
    private $inventarioModel;

    public function __construct($db) {
        $this->inventarioModel = new InventarioModel($db);
    }

    public function registrarVenta($data) {
        // Validar que el JSON tenga los campos mínimos requeridos
        if (isset($data['items']) && is_array($data['items']) && !empty($data['responsable'])) {
            try {
                // Llamar al modelo que maneja la transacción ACID
                $this->inventarioModel->registrarVenta($data['items'], $data['responsable']);
                
                http_response_code(201);
                echo json_encode([
                    "status" => "success",
                    "message" => "Venta registrada y stock actualizado correctamente."
                ]);
            } catch (Exception $e) {
                // Capturar el error (ej. falta de stock) y devolver un 400 Bad Request
                http_response_code(400);
                echo json_encode([
                    "status" => "error",
                    "message" => $e->getMessage()
                ]);
            }
        } else {
            http_response_code(400);
            echo json_encode([
                "status" => "error",
                "message" => "Datos incompletos. Se requiere un array de 'items' y un 'responsable'."
            ]);
        }
    }
}
?>