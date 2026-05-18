<?php
//header("Content-Type: index/json");
header("Access-Control-Allow-Origin:*");
$db = new PDO("mysql:host=127.0.0.1:3306;dbname=meteobdd","root","");


$ville = $_POST['city'];
$meteo = $_POST['meteo'];
$temp = $_POST['temperature'];

//$sendVIlle = $db->query("INSERT INTO ville VALUES('', '$ville')");
/*$Meteo = $db->prepare("SELECT * FROM meteo");
$Meteo->execute([]);
echo $resultat;
$array = [];
while($row = $Meteo->fetch(PDO::FETCH_ASSOC)){
    $array[] = $row;
}
echo ($array);*/
$sendMeteo = $db->query("INSERT INTO meteo VALUES('', '$meteo', '$temp', NOW())");
//$sendMeteo->execute([$meteo, $temp]);
//$sendMeteo.exec();
var_dump($sendMeteo);

/*
$getMeteo = $db->query("SELECT * FROM meteo");

var_dump($getMeteo);*/

//$response = $db->query('SELECT * FROM ville');
//var_dump($_POST);

/*while ($donnees = $response->fetch()){
    ?>

}*/

//echo json_encode($response);
//$stmt = $db->prepare("INSERT INTO meteo(meteoactuel, ville) VALUES(:meteo, :ville)");
echo "<br/>";
echo "L'ensemble des meteos misent :";
echo "<br/>";
$responseMeteo = $db->query('SELECT * FROM meteo');

$result = $responseMeteo->fetchAll(\PDO::FETCH_ASSOC);
//isset($city)
print_r($result);
