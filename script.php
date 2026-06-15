<?php

require_once __DIR__ . '/db_config.php';
$con = hms_db_connect('auth');

$result = mysqli_query($con, "SELECT auth_id, password_hash FROM users_auth");
$count = 0;
while ($row = mysqli_fetch_assoc($result)) {
    if (strpos($row['password_hash'], '$2y$') === 0 || strpos($row['password_hash'], '$2a$') === 0 || strpos($row['password_hash'], '$2b$') === 0) {
        continue;
    }
    $hashed = password_hash($row['password_hash'], PASSWORD_DEFAULT);
    $stmt = mysqli_prepare($con, "UPDATE users_auth SET password_hash = ? WHERE auth_id = ?");
    mysqli_stmt_bind_param($stmt, "si", $hashed, $row['auth_id']);
    mysqli_stmt_execute($stmt);
    mysqli_stmt_close($stmt);
    $count++;
}

mysqli_close($con);
?>
