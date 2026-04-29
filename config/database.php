<?php
/**
 * Configuração de Conexão com Banco de Dados
 * Nosso Lugar Igreja
 */

class Database {
    private $host = "localhost";
    private $db_name = "nossolugarigreja";
    private $username = "root";
    private $password = "";
    private $charset = "utf8mb4";
    public $conn;

    /**
     * Conectar ao banco de dados usando PDO
     */
    public function getConnection() {
        $this->conn = null;

        try {
            $dsn = "mysql:host=" . $this->host . ";dbname=" . $this->db_name . ";charset=" . $this->charset;
            
            $options = [
                PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
                PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
                PDO::ATTR_EMULATE_PREPARES => false,
                PDO::MYSQL_ATTR_INIT_COMMAND => "SET NAMES utf8mb4"
            ];

            $this->conn = new PDO($dsn, $this->username, $this->password, $options);
            
        } catch(PDOException $exception) {
            echo "Erro de conexão: " . $exception->getMessage();
        }

        return $this->conn;
    }

    /**
     * Fechar conexão
     */
    public function closeConnection() {
        $this->conn = null;
    }
}

/**
 * Exemplo de uso:
 * 
 * require_once 'config/database.php';
 * 
 * $database = new Database();
 * $db = $database->getConnection();
 * 
 * // Fazer consultas...
 * 
 * $database->closeConnection();
 */
?>
