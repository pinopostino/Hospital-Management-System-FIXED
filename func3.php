<?php
session_start();
require_once __DIR__ . '/db_config.php';
$con=hms_db_connect('ops');
$con_auth=hms_db_connect('auth');
if(isset($_POST['adsub'])){
	$username=$_POST['username1'];
    $password=$_POST['password2'];
    
    // FIX RIGA 8: Prepared Statement per il login admin
    $stmt = mysqli_prepare($con_auth, "SELECT * FROM users_auth WHERE id_utente=? AND ruolo='admin';");
    mysqli_stmt_bind_param($stmt, "s", $username);
    mysqli_stmt_execute($stmt);
    $result = mysqli_stmt_get_result($stmt);
    mysqli_stmt_close($stmt);
    $row = mysqli_fetch_array($result, MYSQLI_ASSOC);

	if($row && hms_password_matches($password, $row['password_hash']))
	{
		$_SESSION['username']=$username;
		header("Location:admin-panel1.php");
	}
	else
		// header("Location:error2.php");
		echo("<script>alert('Invalid Username or Password. Try Again!');
          window.location.href = 'index.php';</script>");
}
if(isset($_POST['update_data']))
{
	$contact=$_POST['contact'];
    $status=$_POST['status'];
    
    // FIX RIGA 24: Prepared Statement per l'update del pagamento
    $stmt = mysqli_prepare($con, "UPDATE appointmenttb SET payment=? WHERE contact=?");
    mysqli_stmt_bind_param($stmt, "ss", $status, $contact);
    $result = mysqli_stmt_execute($stmt);
    mysqli_stmt_close($stmt);

	if($result)
		header("Location:updated.php");
}




function display_docs()
{
    global $con;
    $query="SELECT * FROM doctb";
    $result=mysqli_query($con,$query);
    while($row=mysqli_fetch_array($result))
    {
        $name=$row['username'];
        
        // FIX RIGA 41: Sanificazione dell'output contro le XSS
        $safe_name = htmlspecialchars($name, ENT_QUOTES, 'UTF-8');
        echo '<option value="'.$safe_name.'">'.$safe_name.'</option>';
    }
}

if(isset($_POST['doc_sub']))
{
    $name=$_POST['name'];
    
    // FIX RIGA 49: Prepared Statement per l'inserimento del dottore
    $stmt = mysqli_prepare($con, "INSERT INTO doctb(username) VALUES (?)");
    mysqli_stmt_bind_param($stmt, "s", $name);
    $result = mysqli_stmt_execute($stmt);
    mysqli_stmt_close($stmt);
	
	if($result)
		header("Location:adddoc.php");
}
