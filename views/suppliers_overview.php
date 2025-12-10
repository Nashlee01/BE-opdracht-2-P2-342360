<?php
// Expects $suppliers array from controller
?><!doctype html>
<html>
<head><meta charset="utf-8"><title>Overzicht Leveranciers</title></head>
<body>
  <h1>Overzicht Leveranciers</h1>
  <table border="1" cellpadding="6">
    <tr><th>Naam</th><th>Contactpersoon</th><th>Aantal verschillende producten</th><th>Acties</th></tr>
    <?php foreach ($suppliers as $s): ?>
      <tr>
        <td><?= htmlspecialchars($s['Naam']) ?></td>
        <td><?= htmlspecialchars($s['ContactPersoon']) ?></td>
        <td><?= htmlspecialchars($s['AantalVerschillendeProducten']) ?></td>
        <td><a href="?route=products&lid=<?= (int)$s['Id'] ?>">Box (toon producten)</a></td>
      </tr>
    <?php endforeach; ?>
  </table>
</body>
</html>
