<?php 
require_once __DIR__ . '/db_config.php';
$con=hms_db_connect('auth');
if(isset($_POST['btnSubmit']))
{
	if(!isset($_POST['privacy_notice_ack'])) {
		echo '<script type="text/javascript">';
		echo 'alert("Please read and accept the privacy notice before sending the message.");';
		echo 'window.location.href = "contact.html";';
		echo '</script>';
		exit;
	}
	$name = $_POST['txtName'];
	$email = $_POST['txtEmail'];
	$contact = $_POST['txtPhone'];
	$message = $_POST['txtMsg'];

	// FIX RIGA 11: Prepared Statement per blindare l'inserimento del messaggio
	$stmt = mysqli_prepare($con, "INSERT INTO contact(name, email, contact, message) VALUES (?, ?, ?, ?)");
	mysqli_stmt_bind_param($stmt, "ssss", $name, $email, $contact, $message);
	$result = mysqli_stmt_execute($stmt);
	mysqli_stmt_close($stmt);
	
	if($result)
    {
    	echo '<script type="text/javascript">'; 
		echo 'alert("Message sent successfully!");'; 
		echo 'window.location.href = "contact.html";';
		echo '</script>';
    }
}
