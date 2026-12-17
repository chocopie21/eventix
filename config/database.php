<?php
/**
 * EVENTIX - Database Connection (PDO)
 * Menggunakan PDO dengan Prepared Statements untuk keamanan query dari SQL Injection.
 */

// Muat konfigurasi khusus hosting (misal InfinityFree) jika tersedia
if (file_exists(__DIR__ . '/database.hosting.php')) {
    require_once __DIR__ . '/database.hosting.php';
}

// Konfigurasi Database: baca dari Environment Variables (Vercel/Railway/Docker) jika tersedia, fallback ke lokal XAMPP
defined('DB_HOST')    or define('DB_HOST', getenv('DB_HOST') ?: 'localhost');
defined('DB_PORT')    or define('DB_PORT', getenv('DB_PORT') ?: '3306');
defined('DB_NAME')    or define('DB_NAME', getenv('DB_NAME') ?: 'eventix');
defined('DB_USER')    or define('DB_USER', getenv('DB_USER') ?: 'root');
defined('DB_PASS')    or define('DB_PASS', getenv('DB_PASS') !== false ? getenv('DB_PASS') : '');
defined('DB_CHARSET') or define('DB_CHARSET', getenv('DB_CHARSET') ?: 'utf8mb4');
defined('DB_SSL')     or define('DB_SSL', getenv('DB_SSL') === '1' || getenv('DB_SSL') === 'true');

/**
 * Mendapatkan instance koneksi PDO tunggal (Singleton pattern)
 * 
 * @return PDO
 * @throws PDOException
 */
function getDBConnection(): PDO
{
    static $pdo = null;

    if ($pdo === null) {
        $dsn = sprintf(
            'mysql:host=%s;port=%s;dbname=%s;charset=%s',
            DB_HOST,
            DB_PORT,
            DB_NAME,
            DB_CHARSET
        );

        $options = [
            PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES   => false,
            PDO::MYSQL_ATTR_INIT_COMMAND => "SET NAMES " . DB_CHARSET
        ];

        // Aktifkan TLS/SSL untuk Cloud MySQL (TiDB Cloud, Aiven, Railway) jika DB_SSL=true
        if (defined('DB_SSL') && DB_SSL) {
            $sslCa = getenv('DB_SSL_CA') ?: (__DIR__ . '/isrgrootx1.pem');
            if ($sslCa && file_exists($sslCa)) {
                $options[PDO::MYSQL_ATTR_SSL_CA] = $sslCa;
            }
            $options[PDO::MYSQL_ATTR_SSL_VERIFY_SERVER_CERT] = true;
        }

        try {
            $pdo = new PDO($dsn, DB_USER, DB_PASS, $options);
            // Nonaktifkan ONLY_FULL_GROUP_BY pada sesi MySQL/TiDB Cloud agar query agregasi kompatibel
            try {
                $pdo->exec("SET SESSION sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''))");
            } catch (PDOException $ignored) {
            }
        } catch (PDOException $e) {
            // Log pesan error teknis ke error_log server
            error_log("[EVENTIX Database Error] " . $e->getMessage());

            // Tampilkan pesan bersahabat jika koneksi gagal
            http_response_code(500);
            die("Koneksi database gagal. Pastikan service MySQL/MariaDB aktif dan database 'eventix' telah diimpor dari database/eventix.sql.");
        }
    }

    return $pdo;
}

// Inisialisasi variabel global $pdo agar dapat langsung digunakan di query script
$pdo = getDBConnection();
