<?php 
include __DIR__ . '/../config/database.php';
header("Access-Control-Allow-Origin: */*");

$pdo = getDbConnection();

header("Content-Type: application/json");

// Create connection
// $conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
// if ($conn->connect_error) {
//   die("Connection failed: " . $conn->connect_error);
// }

$sql = "SELECT * FROM foods";
// Execute the SQL query
$result = $pdo->query($sql);

// Process the result set
if ($result->rowCount() > 0) {
  echo json_encode($result->fetchAll(PDO::FETCH_ASSOC), JSON_PRETTY_PRINT);

} else {
  echo "0 results";
}

// $conn->close();

