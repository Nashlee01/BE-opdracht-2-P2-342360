<?php
// Expects $product (array), $leverancierId (int), $productId (int), and $message (optional)
if (!isset($product)) { $product = null; }
?><!doctype html>
<html>
<head><meta charset="utf-8"><title>Levering product</title></head>
<body>
  <h1>Levering product</h1>
  <?php if ($product === null): ?>
    <p>Product niet gevonden.</p>
    <p><a href="?route=suppliers">Terug</a></p>
  <?php else: ?>
    <p><strong>Product:</strong> <?= htmlspecialchars($product['Naam']) ?></p>
    <p><strong>Barcode:</strong> <?= htmlspecialchars($product['Barcode']) ?></p>

    <?php if (!empty($message)): ?>
      <div style="color:red; border:1px solid #ccc; padding:8px; margin:8px 0;">
        <?= htmlspecialchars($message) ?>
      </div>
      <script>setTimeout(function(){ window.location.href='?route=products&lid=<?= (int)$leverancierId ?>'; }, 4000);</script>
    <?php endif; ?>

    <form method="post" action="?route=add_delivery">
      <input type="hidden" name="productId" value="<?= (int)$productId ?>">
      <input type="hidden" name="leverancierId" value="<?= (int)$leverancierId ?>">
      <div>
        <label>Aantal producteenheden:
          <input type="number" name="aantal" required min="1" step="1">
        </label>
      </div>
      <div>
        <label>Datum eerstvolgende levering:
          <input type="date" name="datumEerstVolgende">
        </label>
      </div>
      <div>
        <label>Datum levering (vandaag):
          <input type="date" name="datumLevering" value="<?= date('Y-m-d') ?>" required>
        </label>
      </div>
      <div>
        <button type="submit">Sla op</button>
        <a href="?route=products&lid=<?= (int)$leverancierId ?>">Annuleer</a>
      </div>
    </form>
  <?php endif; ?>
</body>
</html>
