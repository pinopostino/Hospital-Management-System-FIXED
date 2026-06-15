<?php
function check_login()
{
if(strlen($_SESSION['login'])==0)
	{	
		$host = $_SERVER['HTTP_HOST'];
		$uri  = rtrim(dirname($_SERVER['PHP_SELF']), '/\\');
		$extra="./user-login.php";		
		// Fix: Sanitizzazione dell'URL per prevenire Header Manipulation (CRLF Injection)
		$safe_url = str_replace(array("\r", "\n", "%0d", "%0a"), '', "http://$host$uri/$extra");
		header("Location: $safe_url");
		exit(); // È sempre buona pratica aggiungere exit() dopo un redirect
	}
}
?>