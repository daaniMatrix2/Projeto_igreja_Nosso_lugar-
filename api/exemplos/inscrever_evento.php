<?php
/**
 * Exemplo: Inscrever Usuário em Evento
 * API REST para inscrição em eventos
 */

header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Methods: POST");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

require_once '../../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    echo json_encode(['success' => false, 'message' => 'Método não permitido']);
    exit;
}

$data = json_decode(file_get_contents("php://input"));

if (empty($data->evento_id) || empty($data->usuario_id)) {
    http_response_code(400);
    echo json_encode([
        'success' => false,
        'message' => 'evento_id e usuario_id são obrigatórios'
    ]);
    exit;
}

try {
    $database = new Database();
    $db = $database->getConnection();

    // Chamar a stored procedure
    $query = "CALL sp_inscrever_evento(:evento_id, :usuario_id)";
    $stmt = $db->prepare($query);
    
    $stmt->bindParam(':evento_id', $data->evento_id, PDO::PARAM_INT);
    $stmt->bindParam(':usuario_id', $data->usuario_id, PDO::PARAM_INT);
    
    $stmt->execute();

    http_response_code(201);
    echo json_encode([
        'success' => true,
        'message' => 'Inscrição realizada com sucesso!'
    ], JSON_UNESCAPED_UNICODE);

} catch(PDOException $e) {
    http_response_code(500);
    echo json_encode([
        'success' => false,
        'message' => 'Erro ao realizar inscrição',
        'error' => $e->getMessage()
    ], JSON_UNESCAPED_UNICODE);
}
?>
