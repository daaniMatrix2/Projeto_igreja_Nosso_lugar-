<?php
/**
 * Exemplo: Listar Palavras/Pregações
 * API REST para listar pregações publicadas
 */

header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");

require_once '../../config/database.php';

try {
    $database = new Database();
    $db = $database->getConnection();

    // Consultar palavras publicadas
    $query = "SELECT 
                p.id,
                p.titulo,
                p.descricao,
                p.data_pregacao,
                p.duracao,
                p.video_url,
                p.thumbnail,
                p.visualizacoes,
                p.categoria,
                u.nome as pregador
              FROM palavras p
              LEFT JOIN usuarios u ON p.pregador_id = u.id
              WHERE p.status = 'publicado'
              ORDER BY p.data_pregacao DESC
              LIMIT 20";
    
    $stmt = $db->prepare($query);
    $stmt->execute();

    $palavras = $stmt->fetchAll(PDO::FETCH_ASSOC);

    http_response_code(200);
    echo json_encode([
        'success' => true,
        'total' => count($palavras),
        'data' => $palavras
    ], JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);

} catch(PDOException $e) {
    http_response_code(500);
    echo json_encode([
        'success' => false,
        'message' => 'Erro ao buscar palavras',
        'error' => $e->getMessage()
    ], JSON_UNESCAPED_UNICODE);
}
?>
