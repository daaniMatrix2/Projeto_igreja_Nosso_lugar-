<?php
/**
 * Exemplo: Criar Pedido de Oração
 * API REST para enviar pedidos de oração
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

if (empty($data->nome) || empty($data->pedido)) {
    http_response_code(400);
    echo json_encode([
        'success' => false,
        'message' => 'Nome e pedido são obrigatórios'
    ]);
    exit;
}

try {
    $database = new Database();
    $db = $database->getConnection();

    $query = "INSERT INTO pedidos_oracao 
              (usuario_id, nome, email, telefone, pedido, categoria, anonimo, status) 
              VALUES 
              (:usuario_id, :nome, :email, :telefone, :pedido, :categoria, :anonimo, 'pendente')";
    
    $stmt = $db->prepare($query);
    
    $stmt->bindParam(':usuario_id', $data->usuario_id, PDO::PARAM_INT);
    $stmt->bindParam(':nome', $data->nome);
    $stmt->bindParam(':email', $data->email);
    $stmt->bindParam(':telefone', $data->telefone);
    $stmt->bindParam(':pedido', $data->pedido);
    $stmt->bindParam(':categoria', $data->categoria);
    $stmt->bindParam(':anonimo', $data->anonimo, PDO::PARAM_BOOL);
    
    $stmt->execute();

    http_response_code(201);
    echo json_encode([
        'success' => true,
        'message' => 'Pedido de oração enviado com sucesso! Estaremos orando por você.',
        'pedido_id' => $db->lastInsertId()
    ], JSON_UNESCAPED_UNICODE);

} catch(PDOException $e) {
    http_response_code(500);
    echo json_encode([
        'success' => false,
        'message' => 'Erro ao enviar pedido',
        'error' => $e->getMessage()
    ], JSON_UNESCAPED_UNICODE);
}
?>
