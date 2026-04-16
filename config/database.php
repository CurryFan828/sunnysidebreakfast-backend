<?php
/**
 * Database Configuration
 */

define('DB_HOST', getenv('DB_HOST') ?: 'db5020200683.hosting-data.io');
define('DB_NAME', getenv('DB_NAME') ?: 'dbs15541507');
define('DB_USER', getenv('DB_USER') ?: 'dbu1640486');
define('DB_PASS', getenv('DB_PASS') ?: 'Basketballis#1#1');

/**
 * Get PDO database connection
 */
function getDbConnection(): PDO {
    static $pdo = null;
    
    if ($pdo === null) {
        try {
            $dsn = "mysql:host=" . DB_HOST . ";dbname=" . DB_NAME . ";charset=utf8mb4";
            $pdo = new PDO($dsn, DB_USER, DB_PASS, [
                PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
                PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
                PDO::ATTR_EMULATE_PREPARES => false,
            ]);
        } catch (PDOException $e) {
            http_response_code(500);
            echo json_encode(['error' => 'Database connection failed']);
            exit;
        }
    }
    
    return $pdo;
}