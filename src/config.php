<?php
// Database config - update with your settings before use
define('DB_HOST', '127.0.0.1');
// Database created by the import script
define('DB_NAME', 'jamin_be_opdracht_2');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_CHARSET', 'utf8mb4');

function getDsn(): string {
    return 'mysql:host=' . DB_HOST . ';dbname=' . DB_NAME . ';charset=' . DB_CHARSET;
}
