<html>
<link rel="stylesheet" href="style.css">
<body>
<header>
<blockquote>
    <a href="index.php"><img src="image/logom.png" width="190" height="70">></a>
</blockquote>
</header>
<blockquote>
<div class="container">
<center><h1>Giriş</h1></center>
<form action="checklogin.php" method="post">
    Kullanıcı adı:<br><input type="text" name="username"/>
    <br><br>
    Şifre:<br><input type="password" name="pwd" />
    <br><br>
    <input class="button" type="submit" value="Giriş"/>
    <input class="button" type="button" name="cancel" value="İptal" onClick="window.location='index.php';" />
</form>
</div>
<blockquote>
<?php
if (isset($_GET['errcode'])) {
$errorMessages = [
    1 => 'Geçersiz kullanıcı adı veya şifre. Lütfen tekrar deneyin.',
    2 => 'Please login.'
];

$errcode = intval($_GET['errcode']);
if (array_key_exists($errcode, $errorMessages)) {
    echo '<span style="color: red;">' . htmlspecialchars($errorMessages[$errcode]) . '</span>';
}
}
?>
</body>
</html>
