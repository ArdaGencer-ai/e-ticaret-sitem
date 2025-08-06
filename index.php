<html>
<meta http-equiv="Content-Type" content="text/html; charset=utf8"/>
<link rel="stylesheet" href="style.css">
<body>

<?php
session_start();

$servername = "localhost";
$username = "admin";
$password = "123";
$conn = new mysqli($servername, $username, $password);
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
$conn->query("USE eticaret");


if(isset($_POST['ac'])){
    $urunID = $_POST['ac'];
    $quantity = $_POST['quantity'];

    $sql = "SELECT * FROM urunler WHERE UrunID = '$urunID'";
    $result = $conn->query($sql);
    if($row = $result->fetch_assoc()){
        $price = $row['Price'];
        $conn->query("INSERT INTO cart(UrunID, Quantity, Price, TotalPrice) VALUES('$urunID', $quantity, $price, $price * $quantity)");
    }
}


if(isset($_POST['delc'])){
    $conn->query("DELETE FROM cart");
}


$category = isset($_GET['category']) ? $_GET['category'] : '';
$sql = $category ? 
    "SELECT * FROM urunler WHERE Type = '$category'" :
    "SELECT * FROM urunler";
$result = $conn->query($sql);
?>


<?php
echo '<header><blockquote>';
echo '<a href="index.php" style="display: inline-flex; align-items: center; text-decoration: none;">';
echo '<img src="image/logom.png" width="190" height="70">';
echo '<span style="font-size: 22px; margin-left: 10px; color:rgb(255, 255, 255); font-family: sans-serif;">Arda Butik</span>';
echo '</a>';


if(isset($_SESSION['id'])){
    echo '<form class="hf" action="logout.php"><input class="hi" type="submit" name="submitButton" value="Çıkış 🢧"></form>';
    echo '<form class="hf" action="edituser.php"><input class="hi" type="submit" name="submitButton" value="Profili Düzenle"></form>';
} else {
    echo '<form class="hf" action="Register.php"><input class="hi" type="submit" name="submitButton" value="Kayıt ol"></form>';
    echo '<form class="hf" action="login.php"><input class="hi" type="submit" name="submitButton" value="Giriş"></form>';
}
echo '</blockquote></header>';
?>


<aside style="width: 10%; float: left; padding: 10px; border-right: 1px solid #ccc;">
    <h3 style="text-align: center;">Kategoriler</h3>
    <ul style="list-style-type: none; padding-left: 0; display: flex; flex-direction: column; gap: 10px;">
        <li><a href="index.php" style="display: block; padding: 10px; background-color: #f0f0f0; border: 1px solid #ccc; text-align: center; text-decoration: none; color: #333; border-radius: 5px;">Tüm Ürünler</a></li>
        <li><a href="?category=Tekstil" style="display: block; padding: 10px; background-color: #f0f0f0; border: 1px solid #ccc; text-align: center; text-decoration: none; color: #333; border-radius: 5px;">Tekstil</a></li>
        <li><a href="?category=Seramik Cam" style="display: block; padding: 10px; background-color: #f0f0f0; border: 1px solid #ccc; text-align: center; text-decoration: none; color: #333; border-radius: 5px;">Seramik & Cam</a></li>
        <li><a href="?category=Ahsap Metal" style="display: block; padding: 10px; background-color: #f0f0f0; border: 1px solid #ccc; text-align: center; text-decoration: none; color: #333; border-radius: 5px;">Ahşap & Metal</a></li>
        <li><a href="?category=Doğal Detaylar" style="display: block; padding: 10px; background-color: #f0f0f0; border: 1px solid #ccc; text-align: center; text-decoration: none; color: #333; border-radius: 5px;">Doğal Detaylar</a></li>
    </ul>
</aside>



<main style="width: 62%; float: left; padding: 10px;">
    <table id='myTable'>
        <tr>
        <?php
        $sayac = 0;
        while ($row = $result->fetch_assoc()) {
            echo "<td><table>";
            echo "<tr><td><img src='{$row["Image"]}' width='220px' height='200px' style='object-fit: contain;'></td></tr>";
            echo "<tr><td>Başlık: {$row["UrunAdı"]}</td></tr>";
            echo "<tr><td>ISBN: {$row["ISBN"]}</td></tr>";
            echo "<tr><td>Satıcı: {$row["Satıcı"]}</td></tr>";
            echo "<tr><td>Tür: {$row["Type"]}</td></tr>";
            echo "<tr><td>₺{$row["Price"]}</td></tr>";
            echo "<tr><td>
                    <form action='' method='post'>
                        Adet: <input type='number' value='1' name='quantity' style='width: 40px;'/><br>
                        <input type='hidden' name='ac' value='{$row["UrunID"]}'/>
                        <input class='button' type='submit' value='+ Sepete Ekle'/>
                    </form>
                  </td></tr>";
            echo "</table></td>";

            $sayac++;
            if ($sayac % 4 == 0) echo "</tr><tr>";
        }
        ?>
        </tr>
    </table>
</main>


<aside style="width: 20%; float: right; padding: 10px; height: 500px; overflow-y: auto; border-left: 1px solid #ccc; box-sizing: border-box; min-height: 300px;">
    <?php
    $sql = "SELECT urunler.UrunAdı, urunler.Image, cart.Price, cart.Quantity, cart.TotalPrice 
            FROM urunler, cart WHERE urunler.UrunID = cart.UrunID";
    $result = $conn->query($sql);

    echo "<table style='width: 100%;'>";
    echo "<th style='text-align:left;'>🛒 Sepet <form style='float:right;' method='post'><input type='hidden' name='delc'/><input class='cbtn' type='submit' value='🗑️'></form></th>";
    
    $total = 0;
    if ($result->num_rows > 0) {
        while($row = $result->fetch_assoc()){
            echo "<tr><td>";
            echo "<img src='{$row["Image"]}' width='40%'><br>";
            echo "{$row['UrunAdı']}<br>₺{$row['Price']}<br>";
            echo "Adet: {$row['Quantity']}<br>";
            echo "Toplam: ₺{$row['TotalPrice']}</td></tr>";
            $total += $row['TotalPrice'];
        }
    } else {
        echo "<tr><td>Sepetiniz boş.</td></tr>";
    }

    echo "<tr><td style='text-align:right;'><b>Genel Toplam: ₺{$total}</b><br><center><form action='checkout.php' method='post'><input class='button' type='submit' name='checkout' value='ÖDEME'></form></center></td></tr>";
    echo "</table>";
    ?>
</aside>



<footer style="clear: both; background-color:#000; color:#3f9fff; padding:20px; text-align:center; margin-top: 20px;">
    <div>
        <a href="https://www.facebook.com/" style="margin: 0 10px;">Facebook</a>
        <a href="https://twitter.com/" style="margin: 0 10px;">Twitter</a>
        <a href="https://www.instagram.com/" style="margin: 0 10px;">Instagram</a>
        <a href="https://www.linkedin.com/" style="margin: 0 10px;">LinkedIn</a>
        <a href="hakkimizda.html" style="margin: 0 10px;">Hakkımızda</a>
        <a href="gizlilik.html" style="margin: 0 10px;">Gizlilik</a>
        <a href="iletisim.html" style="margin: 0 10px;">İletişim</a>
    </div>
    <p>© Tüm Hakları Saklıdır.</p>
</footer>

</body>
</html>
