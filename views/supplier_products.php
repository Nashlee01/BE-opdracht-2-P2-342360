<?php
// Expects $products array and $_GET['lid'] available
?><!doctype html>
<html>
<head><meta charset="utf-8"><title>Geleverde producten</title>
  <meta http-equiv="refresh" content="">
  </head>
<body>
  <h1>Geleverde producten - Leverancier <?= isset($_GET['lid']) ? (int)$_GET['lid'] : '' ?></h1>
  <?php if (empty($products)): ?>
    <p>Dit bedrijf heeft tot nu toe geen producten geleverd aan Jamin</p>
    <script>setTimeout(function(){ window.location.href='?route=suppliers'; }, 3000);</script>
  <?php else: ?>
    <table border="1" cellpadding="6">
      <tr><th>Product</th><th>Barcode</th><th>Aantal in Magazijn</th><th>Laatste levering</th><th>Nieuwe levering</th></tr>
      <?php foreach ($products as $p): ?>
        <tr>
          <td><?= htmlspecialchars($p['Naam']) ?></td>
          <td><?= htmlspecialchars($p['Barcode']) ?></td>
          <td><?= htmlspecialchars($p['AantalInMagazijn']) ?></td>
          <td><?= htmlspecialchars($p['LaatsteLevering']) ?></td>
          <td>
            <a href="?route=delivery_form&lid=<?= (int)$_GET['lid'] ?>&pid=<?= (int)$p['ProductId'] ?>">Plus</a>
            <?php if (isset($p['IsActief']) && $p['IsActief'] == "\0"): ?>
              <small style="color:red"> (inactief)</small>
            <?php endif; ?>
          </td>
        </tr>
      <?php endforeach; ?>
    </table>
  <?php endif; ?>
</body>
</html>
