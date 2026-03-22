<?php 
$host = getenv('DB_HOST');
$db   = getenv('DB_NAME');
$port = getenv('DB_PORT');
$user = getenv('DB_USER');
$pass = getenv('DB_PASSWORD');
$charset = 'utf8mb4';

printf("Host: %s\n", $host);
printf("Database: %s\n", $db);
printf("Port: %s\n", $port);
printf("User: %s\n", $user);
printf("Password: %s\n", $pass);
?>