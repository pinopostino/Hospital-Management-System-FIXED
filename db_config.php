<?php
if (!defined('HMS_DB_CONFIG_LOADED')) {
  define('HMS_DB_CONFIG_LOADED', true);
  define('HMS_DB_SERVER', 'localhost');
  define('HMS_DB_USER', 'root');
  define('HMS_DB_PASS', '');
  define('HMS_DB_AUTH', 'db_public_auth');
  define('HMS_DB_OPS', 'db_hms_ops');
  define('HMS_DB_CLINICAL', 'db_clinical_records');

  function hms_db_name($zone) {
    if ($zone === 'auth' || $zone === 'public') {
      return HMS_DB_AUTH;
    }
    if ($zone === 'clinical') {
      return HMS_DB_CLINICAL;
    }
    return HMS_DB_OPS;
  }

  function hms_db_connect($zone = 'ops') {
    $con = mysqli_connect(HMS_DB_SERVER, HMS_DB_USER, HMS_DB_PASS, hms_db_name($zone));
    if (!$con) {
      die('Connection failed: ' . mysqli_connect_error());
    }
    return $con;
  }

  function hms_password_matches($plain, $stored) {
    $stored = (string) $stored;
    if (strpos($stored, '$2y$') === 0 || strpos($stored, '$2a$') === 0 || strpos($stored, '$2b$') === 0) {
      return password_verify($plain, $stored);
    }
    return hash_equals($stored, (string) $plain);
  }
}
?>
