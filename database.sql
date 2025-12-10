CREATE DATABASE IF NOT EXISTS `jamin_be_opdracht_2`
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE `jamin_be_opdracht_2`;

-- Drop existing tables to allow re-import
DROP TABLE IF EXISTS `ProductPerAllergeen`;
DROP TABLE IF EXISTS `ProductPerLeverancier`;
DROP TABLE IF EXISTS `Magazijn`;
DROP TABLE IF EXISTS `Allergeen`;
DROP TABLE IF EXISTS `Product`;
DROP TABLE IF EXISTS `Leverancier`;

-- Create tables
CREATE TABLE `Leverancier` (
    `Id` INT NOT NULL AUTO_INCREMENT,
    `Naam` VARCHAR(100) NOT NULL,
    `ContactPersoon` VARCHAR(100) DEFAULT NULL,
    `LeverancierNummer` VARCHAR(50) DEFAULT NULL,
    `Mobiel` VARCHAR(25) DEFAULT NULL,
    `IsActief` BIT(1) NOT NULL DEFAULT b'1',
    `Opmerking` VARCHAR(255) DEFAULT NULL,
    `DatumAangemaakt` DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    `DatumGewijzigd` DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `Product` (
    `Id` INT NOT NULL AUTO_INCREMENT,
    `Naam` VARCHAR(150) NOT NULL,
    `Barcode` VARCHAR(32) DEFAULT NULL,
    `IsActief` BIT(1) NOT NULL DEFAULT b'1',
    `Opmerking` VARCHAR(255) DEFAULT NULL,
    `DatumAangemaakt` DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    `DatumGewijzigd` DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `Allergeen` (
    `Id` INT NOT NULL AUTO_INCREMENT,
    `Naam` VARCHAR(100) NOT NULL,
    `Omschrijving` VARCHAR(255) DEFAULT NULL,
    `IsActief` BIT(1) NOT NULL DEFAULT b'1',
    `Opmerking` VARCHAR(255) DEFAULT NULL,
    `DatumAangemaakt` DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    `DatumGewijzigd` DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `Magazijn` (
    `Id` INT NOT NULL AUTO_INCREMENT,
    `ProductId` INT NOT NULL,
    `VerpakkingsEenheid` DECIMAL(6,2) DEFAULT NULL,
    `AantalAanwezig` INT DEFAULT NULL,
    `IsActief` BIT(1) NOT NULL DEFAULT b'1',
    `Opmerking` VARCHAR(255) DEFAULT NULL,
    `DatumAangemaakt` DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    `DatumGewijzigd` DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (`Id`),
    UNIQUE KEY `UQ_Magazijn_Product` (`ProductId`),
    CONSTRAINT `FK_Magazijn_Product` FOREIGN KEY (`ProductId`) REFERENCES `Product`(`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `ProductPerLeverancier` (
    `Id` INT NOT NULL AUTO_INCREMENT,
    `LeverancierId` INT NOT NULL,
    `ProductId` INT NOT NULL,
    `DatumLevering` DATETIME(6) DEFAULT NULL,
    `Aantal` INT DEFAULT NULL,
    `DatumEerstVolgendeLevering` DATETIME(6) DEFAULT NULL,
    `IsActief` BIT(1) NOT NULL DEFAULT b'1',
    `Opmerking` VARCHAR(255) DEFAULT NULL,
    `DatumAangemaakt` DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    `DatumGewijzigd` DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (`Id`),
    KEY `IX_PPL_Leverancier_Product` (`LeverancierId`,`ProductId`),
    CONSTRAINT `FK_PPL_Leverancier` FOREIGN KEY (`LeverancierId`) REFERENCES `Leverancier`(`Id`) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT `FK_PPL_Product` FOREIGN KEY (`ProductId`) REFERENCES `Product`(`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `ProductPerAllergeen` (
    `Id` INT NOT NULL AUTO_INCREMENT,
    `ProductId` INT NOT NULL,
    `AllergeenId` INT NOT NULL,
    `IsActief` BIT(1) NOT NULL DEFAULT b'1',
    `Opmerking` VARCHAR(255) DEFAULT NULL,
    `DatumAangemaakt` DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    `DatumGewijzigd` DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (`Id`),
    CONSTRAINT `FK_PPA_Product` FOREIGN KEY (`ProductId`) REFERENCES `Product`(`Id`) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT `FK_PPA_Allergeen` FOREIGN KEY (`AllergeenId`) REFERENCES `Allergeen`(`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert initial data
INSERT INTO `Leverancier` (`Id`,`Naam`,`ContactPersoon`,`LeverancierNummer`,`Mobiel`) VALUES
(1,'Venco','Bert van Linge','L1029384719','06-28493827'),
(2,'Astra Sweets','Jasper del Monte','L1029284315','06-39398734'),
(3,'Haribo','Sven Stalman','L1029324748','06-24383291'),
(4,'Basset','Joyce Stelterberg','L1023845773','06-48293823'),
(5,'De Bron','Remco Veenstra','L1023857736','06-34291234'),
(6,'Quality Street','Johan Nooij','L1029234586','06-23458456');

INSERT INTO `Product` (`Id`,`Naam`,`Barcode`) VALUES
(1,'Mintnopjes','8719587231278'),
(2,'Schoolkrijt','8719587326713'),
(3,'Honingdrop','8719587327836'),
(4,'Zure Beren','8719587321441'),
(5,'Cola Flesjes','8719587321237'),
(6,'Turtles','8719587322245'),
(7,'Witte Muizen','8719587328256'),
(8,'Reuzen Slangen','8719587325641'),
(9,'Zoute Rijen','8719587322739'),
(10,'Winegums','8719587327527'),
(11,'Drop Munten','8719587322345'),
(12,'Kruis Drop','8719587322265'),
(13,'Zoute Ruitjes','8719587323256');

INSERT INTO `Allergeen` (`Id`,`Naam`,`Omschrijving`) VALUES
(1,'Gluten','Dit product bevat gluten'),
(2,'Gelatine','Dit product bevat gelatine'),
(3,'AZO-Kleurstof','Dit product bevat AZO-kleurstoffen'),
(4,'Lactose','Dit product bevat lactose'),
(5,'Soja','Dit product bevat soja');

INSERT INTO `ProductPerAllergeen` (`Id`,`ProductId`,`AllergeenId`) VALUES
(1,1,2),(2,1,1),(3,1,3),(4,3,4),(5,6,5),(6,9,2),(7,9,5),(8,10,2),(9,12,4),(10,13,1),(11,13,4),(12,13,5);

INSERT INTO `Magazijn` (`Id`,`ProductId`,`VerpakkingsEenheid`,`AantalAanwezig`) VALUES
(1,1,5.00,453),(2,2,2.50,400),(3,3,5.00,1),(4,4,1.00,800),(5,5,3.00,234),(6,6,2.00,345),(7,7,1.00,795),(8,8,10.00,233),(9,9,2.50,123),(10,10,3.00,NULL),(11,11,2.00,367),(12,12,1.00,467),(13,13,5.00,20);

INSERT INTO `ProductPerLeverancier` (`Id`,`LeverancierId`,`ProductId`,`DatumLevering`,`Aantal`,`DatumEerstVolgendeLevering`) VALUES
(1,1,1,'2024-11-09 00:00:00',23,'2024-11-16 00:00:00'),
(2,1,1,'2024-11-18 00:00:00',21,'2024-11-25 00:00:00'),
(3,1,2,'2024-11-09 00:00:00',12,'2024-11-16 00:00:00'),
(4,1,3,'2024-11-10 00:00:00',11,'2024-11-17 00:00:00'),
(5,2,4,'2024-11-14 00:00:00',16,'2024-11-21 00:00:00'),
(6,2,4,'2024-11-21 00:00:00',23,'2024-11-28 00:00:00'),
(7,2,5,'2024-11-14 00:00:00',45,'2024-11-21 00:00:00'),
(8,2,6,'2024-11-14 00:00:00',30,'2024-11-21 00:00:00'),
(9,3,7,'2024-11-12 00:00:00',12,'2024-11-19 00:00:00'),
(10,3,7,'2024-11-19 00:00:00',23,'2024-11-26 00:00:00'),
(11,3,8,'2024-11-10 00:00:00',12,'2024-11-17 00:00:00'),
(12,3,9,'2024-11-11 00:00:00',1,'2024-11-18 00:00:00'),
(13,4,10,'2024-11-16 00:00:00',24,'2024-11-30 00:00:00'),
(14,5,11,'2024-11-10 00:00:00',47,'2024-11-17 00:00:00'),
(15,5,11,'2024-11-19 00:00:00',60,'2024-11-26 00:00:00'),
(16,5,12,'2024-11-11 00:00:00',45,NULL),(17,5,13,'2024-11-12 00:00:00',23,NULL);

-- Mark Winegums (Id 10) inactive to match scenario_02
UPDATE `Product` SET `IsActief` = b'0' WHERE `Id` = 10;

-- Stored procedures (used by PHP MVC)
DELIMITER $$
CREATE PROCEDURE `sp_get_suppliers_with_product_count`()
BEGIN
    SELECT l.Id, l.Naam, l.ContactPersoon, l.Mobiel,
                 COUNT(DISTINCT ppl.ProductId) AS AantalVerschillendeProducten
    FROM Leverancier l
    LEFT JOIN ProductPerLeverancier ppl ON ppl.LeverancierId = l.Id AND ppl.IsActief = b'1'
    GROUP BY l.Id
    ORDER BY AantalVerschillendeProducten DESC;
END$$

CREATE PROCEDURE `sp_get_products_by_supplier`(IN in_LeverancierId INT)
BEGIN
    SELECT p.Id AS ProductId, p.Naam, p.Barcode,
                 IFNULL(m.AantalAanwezig,0) AS AantalInMagazijn,
                 MAX(ppl.DatumLevering) AS LaatsteLevering,
                 p.IsActief
    FROM Product p
    INNER JOIN ProductPerLeverancier ppl ON ppl.ProductId = p.Id
    LEFT JOIN Magazijn m ON m.ProductId = p.Id
    WHERE ppl.LeverancierId = in_LeverancierId
    GROUP BY p.Id
    ORDER BY AantalInMagazijn DESC;
END$$

CREATE PROCEDURE `sp_add_delivery`(
    IN in_ProductId INT,
    IN in_LeverancierId INT,
    IN in_Aantal INT,
    IN in_DatumLevering DATETIME(6),
    IN in_DatumEerstVolgende DATETIME(6)
)
BEGIN
    DECLARE v_isActief BIT(1);
    SELECT IsActief INTO v_isActief FROM Product WHERE Id = in_ProductId;
    IF v_isActief = b'0' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Het product wordt niet meer geproduceerd';
    END IF;

    START TRANSACTION;
        INSERT INTO ProductPerLeverancier (LeverancierId, ProductId, DatumLevering, Aantal, DatumEerstVolgendeLevering)
        VALUES (in_LeverancierId, in_ProductId, in_DatumLevering, in_Aantal, in_DatumEerstVolgende);

        IF (SELECT COUNT(*) FROM Magazijn WHERE ProductId = in_ProductId) = 0 THEN
            INSERT INTO Magazijn (ProductId, VerpakkingsEenheid, AantalAanwezig, DatumAangemaakt)
            VALUES (in_ProductId, NULL, in_Aantal, NOW(6));
        ELSE
            UPDATE Magazijn
            SET AantalAanwezig = IFNULL(AantalAanwezig,0) + in_Aantal,
                    DatumGewijzigd = NOW(6)
            WHERE ProductId = in_ProductId;
        END IF;
    COMMIT;
END$$
DELIMITER ;

-- End of create script
