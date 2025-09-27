<?php
$_GET["server"] = "mariadb";
$_GET["username"] = "irozhkov";
$_GET["db"] = "wordpress";

$ADMINER_DIRECTORY = '.';
?>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Adminer</title>
    <script src="/block-back.js"></script>
</head>
<body>
<?php
include "adminer.php";
?>
</body>
</html>

