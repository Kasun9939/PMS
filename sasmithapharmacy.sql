-- Sasmitha Pharmacy Management System - database
-- Import this into an empty database named: sasmithapharmacy
-- Demo login: username admin / password admin123

SET NAMES utf8mb4;

DROP TABLE IF EXISTS `login_details`;
CREATE TABLE `login_details` (
  `Username` varchar(50) NOT NULL,
  `Password` varchar(50) NOT NULL,
  `contactNo` varchar(20) DEFAULT NULL,
  `nic` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `login_details` (`Username`, `Password`, `contactNo`, `nic`) VALUES
('admin', 'admin123', '0210000000', 'DEMO0001');

DROP TABLE IF EXISTS `customer`;
CREATE TABLE `customer` (
  `CusID` int NOT NULL,
  `CusName` varchar(100) NOT NULL,
  `CusContact` int DEFAULT NULL,
  `CusAddress` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`CusID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `customer` (`CusID`, `CusName`, `CusContact`, `CusAddress`) VALUES
(1, 'Nimal Perera', 211234501, '12 Main Road, Colombo'),
(2, 'Sara Fernando', 211234502, '45 Lake Drive, Kandy'),
(3, 'Ravi Silva', 211234503, '8 Temple Lane, Galle');

DROP TABLE IF EXISTS `employee`;
CREATE TABLE `employee` (
  `EmpID` int NOT NULL,
  `EmpName` varchar(100) NOT NULL,
  `EmpContact` int DEFAULT NULL,
  `EmpAddress` varchar(255) DEFAULT NULL,
  `EmpSalary` int DEFAULT NULL,
  PRIMARY KEY (`EmpID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `employee` (`EmpID`, `EmpName`, `EmpContact`, `EmpAddress`, `EmpSalary`) VALUES
(1, 'Kamal Jayasinghe', 211234601, '3 Station Road, Colombo', 65000),
(2, 'Dilani Wickrama', 211234602, '19 Hill Street, Kandy', 58000);

DROP TABLE IF EXISTS `item`;
CREATE TABLE `item` (
  `itemID` int NOT NULL,
  `itemName` varchar(100) NOT NULL,
  `quantity` int DEFAULT NULL,
  `price` int DEFAULT NULL,
  PRIMARY KEY (`itemID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `item` (`itemID`, `itemName`, `quantity`, `price`) VALUES
(101, 'Paracetamol 500mg', 200, 5),
(102, 'Amoxicillin 250mg', 120, 18),
(103, 'Vitamin C 1000mg', 80, 25),
(104, 'Cough Syrup 100ml', 40, 350);

DROP TABLE IF EXISTS `stock`;
CREATE TABLE `stock` (
  `ItemCode` int NOT NULL,
  `ItemName` varchar(100) NOT NULL,
  `Qty` int DEFAULT NULL,
  `Price` int DEFAULT NULL,
  PRIMARY KEY (`ItemCode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `stock` (`ItemCode`, `ItemName`, `Qty`, `Price`) VALUES
(101, 'Paracetamol 500mg', 500, 4),
(102, 'Amoxicillin 250mg', 300, 15),
(103, 'Vitamin C 1000mg', 250, 20);

DROP TABLE IF EXISTS `sales`;
CREATE TABLE `sales` (
  `Date` date DEFAULT NULL,
  `ItemCode` int DEFAULT NULL,
  `ItemName` varchar(100) DEFAULT NULL,
  `Quantity` int DEFAULT NULL,
  `Total` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `sales` (`Date`, `ItemCode`, `ItemName`, `Quantity`, `Total`) VALUES
('2026-11-28', 101, 'Paracetamol 500mg', 10, 50),
('2026-11-29', 103, 'Vitamin C 1000mg', 2, 50),
('2026-11-30', 104, 'Cough Syrup 100ml', 1, 350);

DROP TABLE IF EXISTS `vendor`;
CREATE TABLE `vendor` (
  `VenID` int NOT NULL,
  `VenName` varchar(100) NOT NULL,
  `VenContact` varchar(20) DEFAULT NULL,
  `VenAddress` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`VenID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `vendor` (`VenID`, `VenName`, `VenContact`, `VenAddress`) VALUES
(1, 'MediSupply Ltd', '0211234701', '100 Industrial Zone, Colombo'),
(2, 'HealthPlus Distributors', '0211234702', '22 Market Street, Negombo');
