<?php
//header("Content-Type: index/json");
header("Access-Control-Allow-Origin:*");
echo "bonjour";
$db = new PDO("mysql:host=127.0.0.1:3306;dbname=meteo","root","");



$stmt = $db->prepare("SELECT * FROM ville");
$stmt->execute();
$array = [];
while($row = $stmt->fetch(PDO::FETCH_ASSOC)){
    $array[] = $row;
}
echo json_encode($array);