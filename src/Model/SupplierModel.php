<?php
namespace App\Model;

use App\Model\Database;
use PDO;

class SupplierModel
{
    private PDO $db;

    public function __construct()
    {
        $this->db = Database::getConnection();
    }

    public function getSuppliersWithProductCount(): array
    {
        $stmt = $this->db->query('CALL sp_get_suppliers_with_product_count()');
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    public function getProductsBySupplier(int $leverancierId): array
    {
        $stmt = $this->db->prepare('CALL sp_get_products_by_supplier(:lid)');
        $stmt->bindValue(':lid', $leverancierId, PDO::PARAM_INT);
        $stmt->execute();
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    /**
     * Add a delivery. Throws exception if product inactive (stored procedure signals error).
     */
    public function addDelivery(int $productId, int $leverancierId, int $aantal, string $datumLevering, ?string $datumEerstVolgende = null): void
    {
        $stmt = $this->db->prepare('CALL sp_add_delivery(:pid, :lid, :aantal, :datum, :datumv)');
        $stmt->bindValue(':pid', $productId, PDO::PARAM_INT);
        $stmt->bindValue(':lid', $leverancierId, PDO::PARAM_INT);
        $stmt->bindValue(':aantal', $aantal, PDO::PARAM_INT);
        $stmt->bindValue(':datum', $datumLevering);
        $stmt->bindValue(':datumv', $datumEerstVolgende);
        $stmt->execute();
    }
}
