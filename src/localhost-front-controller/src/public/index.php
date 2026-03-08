<?php
$variable = 'localhost-front-controller';
?>
<!DOCTYPE html>
<html lang="ja">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>localhost</title>
</head>
<body>
  <p>Hello <?= $variable; ?>!</p>
  <p>project root <?= $_SERVER['DOCUMENT_ROOT']; ?></p>
</body>
</html>
