<?php
/**
 * Exemplo: Listar Eventos Futuros
 * API REST para listar eventos da igreja
 */

header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");

require_once '../../config/database.php';

try {
    $database = new Database();
    $db = $database->getConnection();

    // Consultar eventos futuros usando a view
    $query = "SELECT * FROM vw_eventos_futuros LIMIT 10";
    $stmt = $db->prepare($query);
    $stmt->execute();

    $eventos = $stmt->fetchAll(PDO::FETCH_ASSOC);

    if (count($eventos) > 0) {
        http_response_code(200);
        echo json_encode([
            'success' => true,
            'total' => count($eventos),
            'data' => $eventos
        ], JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
    } else {
        http_response_code(200);
        echo json_encode([
            'success' => true,
            'message' => 'Nenhum evento encontrado',
            'data' => []
        ], JSON_UNESCAPED_UNICODE);
    }

} catch(PDOException $e) {
    http_response_code(500);
    echo json_encode([
        'success' => false,
        'message' => 'Erro ao buscar eventos',
        'error' => $e->getMessage()
    ], JSON_UNESCAPED_UNICODE);
}
?>
