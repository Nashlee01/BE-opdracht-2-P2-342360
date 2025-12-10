# BE-opdracht-02 (BE-opdracht-2-P2-studentnummer)

This workspace contains the SQL create script and a minimal MVC/PDO example to implement the user stories for the assignment.

What I added:
- `database.sql` - full create script for six specification tables, system fields and stored procedures
- `sql/create_script.sql` - convenience file for export/import
- `src/config.php` - DB config placeholders
- `src/Model/Database.php` - PDO wrapper
- `src/Model/SupplierModel.php` - model calling stored procedures
- `src/Controller/SupplierController.php` - minimal controller
- `public/index.php` - minimal front controller with homepage link to Overzicht Leveranciers
- `views/` - simple views for overview and products
- `vids/.gitkeep` - placeholder directory for your video recordings

Quick setup (local):
1. Import `database.sql` into your MySQL (phpMyAdmin) or run `mysql -u root -p < database.sql`.
2. Update `src/config.php` with your DB credentials and database name.
3. Start PHP built-in server from repository root:

```powershell
cd c:\DATABASE
php -S localhost:8000 -t public
```

4. Open `http://localhost:8000` in your browser and click `Overzicht Leveranciers`.

Git instructions (to satisfy assignment steps):
```powershell
cd c:\DATABASE
git init
git add .
git commit -m "Initial commit"

# Work on US01
git checkout -b dev-opdracht-2-us01
# ... implement and commit several times (aim for >=10 commits total across task)

# Work on US02
git checkout -b dev-opdracht-2-us02
# ... implement and commit

# When finished
git checkout main
git merge dev-opdracht-2-us01
git merge dev-opdracht-2-us02
git push origin main
```

Video instructions:
- Use `Win + G` to record a short video (<= 60s) demonstrating both user stories in the browser (not code).
- Put the resulting video(s) in the `vids/` directory before your final commit.

Notes:
- The stored procedures included are `sp_get_suppliers_with_product_count`, `sp_get_products_by_supplier`, and `sp_add_delivery` and are designed to be called from PDO.
- `Product` with `Id=10` (Winegums) is marked inactive in the script to match scenario_02 behaviour.
