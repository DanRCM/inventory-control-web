<?php
class InventarioModel {
    private $conn;

    public function __construct($db) {
        $this->conn = $db;
    }

    // Registra una salida múltiple asegurando consistencia matemática
    public function registrarVenta($items, $responsable) {
        try {
            // Iniciar la transacción ACID
            $this->conn->beginTransaction();

            // 1. Crear el registro principal de la transacción
            $queryTransaccion = "INSERT INTO transacciones (tipo_movimiento, responsable) VALUES ('SALIDA', :responsable)";
            $stmt = $this->conn->prepare($queryTransaccion);
            $stmt->bindParam(":responsable", $responsable);
            $stmt->execute();
            
            $transaccion_id = $this->conn->lastInsertId();

            // 2. Procesar cada producto en la venta
            $queryDetalle = "INSERT INTO detalle_transacciones (transaccion_id, producto_id, cantidad) VALUES (:t_id, :p_id, :cantidad)";
            $queryUpdateStock = "UPDATE productos SET stock_actual = stock_actual - :cantidad WHERE id = :p_id AND stock_actual >= :cantidad";

            $stmtDetalle = $this->conn->prepare($queryDetalle);
            $stmtStock = $this->conn->prepare($queryUpdateStock);

            foreach ($items as $item) {
                // Insertar el detalle
                $stmtDetalle->bindParam(":t_id", $transaccion_id);
                $stmtDetalle->bindParam(":p_id", $item['producto_id']);
                $stmtDetalle->bindParam(":cantidad", $item['cantidad']);
                $stmtDetalle->execute();

                // Descontar el stock
                $stmtStock->bindParam(":cantidad", $item['cantidad']);
                $stmtStock->bindParam(":p_id", $item['producto_id']);
                $stmtStock->execute();

                // Validar que el stock realmente se actualizó (evita saldos negativos)
                if ($stmtStock->rowCount() == 0) {
                    throw new Exception("Stock insuficiente para el producto ID: " . $item['producto_id']);
                }
            }

            // Confirmar transacción si todo fue exitoso
            $this->conn->commit();
            return true;

        } catch (Exception $e) {
            // Revertir TODOS los cambios si hubo algún error
            $this->conn->rollBack();
            throw $e;
        }
    }

    // --- REQUERIMIENTOS DE SOFÍA ---
    public function getCatalogo() {
        $stmt = $this->conn->prepare("SELECT * FROM productos ORDER BY nombre ASC");
        $stmt->execute();
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    // --- REQUERIMIENTOS DE DANIEL ---
    public function registrarIngreso($items, $responsable) {
        try {
            $this->conn->beginTransaction();

            $queryTransaccion = "INSERT INTO transacciones (tipo_movimiento, responsable) VALUES ('INGRESO', :responsable)";
            $stmt = $this->conn->prepare($queryTransaccion);
            $stmt->bindParam(":responsable", $responsable);
            $stmt->execute();
            
            $transaccion_id = $this->conn->lastInsertId();

            $queryDetalle = "INSERT INTO detalle_transacciones (transaccion_id, producto_id, cantidad) VALUES (:t_id, :p_id, :cantidad)";
            $queryUpdateStock = "UPDATE productos SET stock_actual = stock_actual + :cantidad WHERE id = :p_id";

            $stmtDetalle = $this->conn->prepare($queryDetalle);
            $stmtStock = $this->conn->prepare($queryUpdateStock);

            foreach ($items as $item) {
                $stmtDetalle->bindParam(":t_id", $transaccion_id);
                $stmtDetalle->bindParam(":p_id", $item['producto_id']);
                $stmtDetalle->bindParam(":cantidad", $item['cantidad']);
                $stmtDetalle->execute();

                $stmtStock->bindParam(":cantidad", $item['cantidad']);
                $stmtStock->bindParam(":p_id", $item['producto_id']);
                $stmtStock->execute();
            }

            $this->conn->commit();
            return true;
        } catch (Exception $e) {
            $this->conn->rollBack();
            throw $e;
        }
    }

    // --- REQUERIMIENTOS DE ALEXANDER ---
    public function getKardex($producto_id) {
        $query = "SELECT t.fecha, t.tipo_movimiento, t.responsable, dt.cantidad 
                  FROM transacciones t 
                  JOIN detalle_transacciones dt ON t.id = dt.transaccion_id 
                  WHERE dt.producto_id = :p_id 
                  ORDER BY t.fecha DESC";
        $stmt = $this->conn->prepare($query);
        $stmt->bindParam(":p_id", $producto_id);
        $stmt->execute();
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    public function registrarAjuste($producto_id, $cantidad, $responsable) {
        // Lógica simplificada: Reemplaza el stock actual por la nueva cantidad ajustada
        try {
            $this->conn->beginTransaction();

            $queryTransaccion = "INSERT INTO transacciones (tipo_movimiento, responsable) VALUES ('AJUSTE', :responsable)";
            $stmt = $this->conn->prepare($queryTransaccion);
            $stmt->bindParam(":responsable", $responsable);
            $stmt->execute();
            
            $transaccion_id = $this->conn->lastInsertId();

            // Guardar en detalle la cantidad exacta que se ajustó en ese momento
            $queryDetalle = "INSERT INTO detalle_transacciones (transaccion_id, producto_id, cantidad) VALUES (:t_id, :p_id, :cantidad)";
            $stmtDetalle = $this->conn->prepare($queryDetalle);
            $stmtDetalle->bindParam(":t_id", $transaccion_id);
            $stmtDetalle->bindParam(":p_id", $producto_id);
            $stmtDetalle->bindParam(":cantidad", $cantidad);
            $stmtDetalle->execute();

            // Actualizar stock de forma absoluta
            $queryUpdateStock = "UPDATE productos SET stock_actual = :cantidad WHERE id = :p_id";
            $stmtStock = $this->conn->prepare($queryUpdateStock);
            $stmtStock->bindParam(":cantidad", $cantidad);
            $stmtStock->bindParam(":p_id", $producto_id);
            $stmtStock->execute();

            $this->conn->commit();
            return true;
        } catch (Exception $e) {
            $this->conn->rollBack();
            throw $e;
        }
    }
}
?>