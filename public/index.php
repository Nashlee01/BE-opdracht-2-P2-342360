<?php
// Minimal front controller for demo purposes
require_once __DIR__ . '/../src/config.php';
require_once __DIR__ . '/../src/Model/Database.php';
require_once __DIR__ . '/../src/Model/SupplierModel.php';
require_once __DIR__ . '/../src/Controller/SupplierController.php';

use App\Controller\SupplierController;

$route = $_GET['route'] ?? '';
$controller = new SupplierController();

if ($route === 'suppliers') {
    $controller->overview();
    exit;
}

if ($route === 'products' && isset($_GET['lid'])) {
    $controller->products((int)$_GET['lid']);
    exit;
}

if ($route === 'delivery_form' && isset($_GET['lid']) && isset($_GET['pid'])) {
  $controller->deliveryForm((int)$_GET['lid'], (int)$_GET['pid']);
  exit;
}

if ($route === 'add_delivery' && $_SERVER['REQUEST_METHOD'] === 'POST') {
  $controller->handleAddDelivery($_POST);
  exit;
}

// homepage with link to Overzicht Leveranciers (requirement step 1)
?><!doctype html>
<html>
<head><meta charset="utf-8"><title>Jamin - Home</title></head>
<body>
  <h1>Jamin - Home</h1>
  <p><a href="?route=suppliers">Overzicht Leveranciers</a></p>
</body>
</html>
