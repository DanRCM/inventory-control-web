<?php
class Response {
    public static function send($statusCode, $status, $message, $data = null) {
        http_response_code($statusCode);
        $response = [
            "status" => $status,
            "message" => $message
        ];
        if ($data !== null) {
            $response["data"] = $data;
        }
        echo json_encode($response);
        exit(); // Detiene la ejecución tras enviar la respuesta
    }
}
?>