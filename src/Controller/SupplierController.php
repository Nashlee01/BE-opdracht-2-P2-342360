<?php
namespace App\Controller;

use App\Model\SupplierModel;

require_once __DIR__ . '/../../src/Model/SupplierModel.php';

class SupplierController
{
    private SupplierModel $model;

    public function __construct()
    {
        $this->model = new SupplierModel();
    }

    public function overview(): void
    {
        $suppliers = $this->model->getSuppliersWithProductCount();
        require __DIR__ . '/../../views/suppliers_overview.php';
    }

    public function products(int $leverancierId): void
    {
        $products = $this->model->getProductsBySupplier($leverancierId);
        require __DIR__ . '/../../views/supplier_products.php';
    }

    public function deliveryForm(int $leverancierId, int $productId, ?string $message = null): void
    {
        // Fetch product info (from products list) to show in form
        $products = $this->model->getProductsBySupplier($leverancierId);
        $product = null;
        foreach ($products as $p) {
            if ((int)$p['ProductId'] === $productId) { 
                $product = $p; 
                break; 
            }
        }
        
        // Make sure we have the product and leverancierId available in the view
        $leverancierId = (int)$leverancierId;
        $productId = (int)$productId;
        
        // Include the view with all required variables in scope
        require __DIR__ . '/../../views/delivery_form.php';
    }

    public function handleAddDelivery(array $data): void
    {
        try {
            $this->model->addDelivery((int)$data['productId'], (int)$data['leverancierId'], (int)$data['aantal'], $data['datumLevering'], $data['datumEerstVolgende'] ?? null);
            // After success, redirect back to products list
            header('Location: ?route=products&lid=' . (int)$data['leverancierId']);
            exit;
        } catch (\PDOException $e) {
            // On error (e.g., product inactive signalled by stored procedure), show message and redirect after 4s
            $msg = $e->getMessage();
            $this->deliveryForm((int)$data['leverancierId'], (int)$data['productId'], $msg);
        }
    }

    public function addDelivery(array $data): void
    {
        // expects keys: productId, leverancierId, aantal, datumLevering, datumEerstVolgende
        $this->model->addDelivery((int)$data['productId'], (int)$data['leverancierId'], (int)$data['aantal'], $data['datumLevering'], $data['datumEerstVolgende'] ?? null);
    }
}
