<?php
namespace App\Model;

use PDO;
use PDOException;

require_once __DIR__ . '/../../src/config.php';

class Database
{
    private static ?PDO $connection = null;

    public static function getConnection(): PDO
    {
        if (self::$connection === null) {
            try {
                $dsn = getDsn();
                self::$connection = new PDO($dsn, DB_USER, DB_PASS, [
                    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
                    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
                ]);
            } catch (PDOException $e) {
                // In production, do not echo credentials or stack traces
                throw new PDOException('Database connection failed: ' . $e->getMessage());
            }
        }
        return self::$connection;
    }
}
