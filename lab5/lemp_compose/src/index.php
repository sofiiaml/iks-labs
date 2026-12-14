<?php
$conn = new mysqli('mysql', 'lemp_user', 'lemp_password', 'lemp_db');
if ($conn->connect_error) { die("Помилка підключення: " . $conn->connect_error); }

$conn->query("CREATE TABLE IF NOT EXISTS messages (id INT AUTO_INCREMENT PRIMARY KEY, content TEXT NOT NULL)");

if ($_SERVER['REQUEST_METHOD'] === 'POST' && !empty($_POST['message'])) {
    $stmt = $conn->prepare("INSERT INTO messages (content) VALUES (?)");
    $stmt->bind_param("s", $_POST['message']);
    $stmt->execute();
}

$result = $conn->query("SELECT content FROM messages ORDER BY id ASC");
?>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>LEMP Docker App</title></head>
<body>
    <h2>LEMP Stack Web App</h2>
    <form method="POST">
        <input type="text" name="message" placeholder="Введіть повідомлення">
        <input type="submit" value="Надіслати">
    </form>
    <?php while ($row = $result->fetch_assoc()) { echo "<div class='msg'>" . htmlspecialchars($row['content']) . "</div>"; } ?>
</body>
</html>
