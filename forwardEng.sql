-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema LittleLemonDB
-- -----------------------------------------------------

CREATE SCHEMA IF NOT EXISTS `LittleLemonDB` DEFAULT CHARACTER SET utf8mb4 ;
USE `LittleLemonDB` ;

-- -----------------------------------------------------
-- Table `LittleLemonDB`.`Customer`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `LittleLemonDB`.`Customer` (
  `CustomerID` INT NOT NULL,
  `CustomerName` VARCHAR(45) NULL,
  `CustomerEmail` VARCHAR(45) NULL,
  `CustomerState` VARCHAR(45) NULL,
  PRIMARY KEY (`CustomerID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `LittleLemonDB`.`Bookings`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `LittleLemonDB`.`Bookings` (
  `BookingID` INT NOT NULL,
  `Date` DATE NULL,
  `TableNumber` INT NULL,
  `BookingsCustomerID` INT NOT NULL,
  PRIMARY KEY (`BookingID`),
  INDEX `BookingsCustomerID_idx` (`BookingsCustomerID` ASC),
  CONSTRAINT `BookingsCustomerID`
    FOREIGN KEY (`BookingsCustomerID`)
    REFERENCES `LittleLemonDB`.`Customer` (`CustomerID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `LittleLemonDB`.`Menu`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `LittleLemonDB`.`Menu` (
  `ItemID` INT NOT NULL,
  `Cuisine` VARCHAR(45) NULL,
  `Starters` VARCHAR(45) NULL,
  `Drinks` VARCHAR(45) NULL,
  `Desserts` VARCHAR(45) NULL,
  PRIMARY KEY (`ItemID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `LittleLemonDB`.`Orders`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `LittleLemonDB`.`Orders` (
  `OrderID` INT NOT NULL,
  `OrderDate` DATE NULL,
  `Quantity` INT NULL,
  `TotalCost` FLOAT NULL,
  `OrdersCustomerID` INT NOT NULL,
  `ItemID` INT NOT NULL,
  PRIMARY KEY (`OrderID`),
  INDEX `ItemID_idx` (`ItemID` ASC),
  INDEX `OrderCustomerID_idx` (`OrdersCustomerID` ASC),
  CONSTRAINT `OrderCustomerID`
    FOREIGN KEY (`OrdersCustomerID`)
    REFERENCES `LittleLemonDB`.`Customer` (`CustomerID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `ItemID`
    FOREIGN KEY (`ItemID`)
    REFERENCES `LittleLemonDB`.`Menu` (`ItemID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `LittleLemonDB`.`Employees`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `LittleLemonDB`.`Employees` (
  `EmployeeID` INT NOT NULL,
  `EmployeeName` VARCHAR(45) NULL,
  `EmployeeSalary` FLOAT NULL,
  PRIMARY KEY (`EmployeeID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `LittleLemonDB`.`Deliveries`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `LittleLemonDB`.`Deliveries` (
  `DeliveryID` INT NOT NULL,
  `DeliveryStatus` VARCHAR(45) NULL,
  `DeliveryDate` DATETIME NULL,
  `OrderID` INT NOT NULL,
  `EmployeeID` INT NOT NULL,
  PRIMARY KEY (`DeliveryID`),
  INDEX `OrderID_idx` (`OrderID` ASC),
  INDEX `EmployeeID_idx` (`EmployeeID` ASC),
  CONSTRAINT `OrderID`
    FOREIGN KEY (`OrderID`)
    REFERENCES `LittleLemonDB`.`Orders` (`OrderID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `EmployeeID`
    FOREIGN KEY (`EmployeeID`)
    REFERENCES `LittleLemonDB`.`Employees` (`EmployeeID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;



--POPULATING TABLES WITH DATA

USE `LittleLemonDB`;

START TRANSACTION;

INSERT INTO `Customer` (`CustomerID`, `CustomerName`, `CustomerEmail`, `CustomerState`) VALUES
(1,  'Ana Souza',       'ana.souza@example.com',       'SP'),
(2,  'Bruno Lima',      'bruno.lima@example.com',      'RJ'),
(3,  'Carla Mendes',    'carla.mendes@example.com',    'MG'),
(4,  'Diego Rocha',     'diego.rocha@example.com',     'SP'),
(5,  'Elisa Martins',   'elisa.martins@example.com',   'PR'),
(6,  'Felipe Alves',    'felipe.alves@example.com',    'BA'),
(7,  'Gabriela Nunes',  'gabriela.nunes@example.com',  'SC'),
(8,  'Henrique Costa',  'henrique.costa@example.com',  'RS'),
(9,  'Isabela Ramos',   'isabela.ramos@example.com',   'SP'),
(10, 'João Pereira',    'joao.pereira@example.com',    'PE');

INSERT INTO `Menu` (`ItemID`, `Cuisine`, `Starters`, `Drinks`, `Desserts`) VALUES
(1,  'Italian',    'Bruschetta',        'Red Wine',       'Tiramisu'),
(2,  'Greek',      'Greek Salad',       'Lemonade',       'Baklava'),
(3,  'Turkish',    'Hummus',            'Ayran',          'Kunefe'),
(4,  'Mexican',    'Guacamole',         'Margarita',      'Churros'),
(5,  'Japanese',   'Edamame',           'Green Tea',      'Mochi'),
(6,  'French',     'Onion Soup',        'White Wine',     'Creme Brulee'),
(7,  'Brazilian',  'Pao de Queijo',     'Caipirinha',     'Brigadeiro'),
(8,  'Indian',     'Samosa',            'Mango Lassi',    'Gulab Jamun'),
(9,  'Spanish',    'Patatas Bravas',    'Sangria',        'Flan'),
(10, 'American',   'Chicken Wings',     'Iced Tea',       'Cheesecake');

INSERT INTO `Employees` (`EmployeeID`, `EmployeeName`, `EmployeeSalary`) VALUES
(1,  'Marcos Silva',     2200.00),
(2,  'Patricia Gomes',   2350.00),
(3,  'Rafael Dias',      2100.00),
(4,  'Juliana Freitas',  2600.00),
(5,  'Thiago Barbosa',   2250.00),
(6,  'Camila Duarte',    2800.00),
(7,  'Lucas Teixeira',   2150.00),
(8,  'Fernanda Castro',  3100.00),
(9,  'Gustavo Moreira',  2400.00),
(10, 'Renata Cardoso',   3500.00);

INSERT INTO `Bookings` (`BookingID`, `Date`, `TableNumber`, `BookingsCustomerID`) VALUES
(1,  '2026-10-05', 3,  1),
(2,  '2026-10-18', 7,  2),
(3,  '2026-11-02', 1,  3),
(4,  '2026-11-14', 5,  1),
(5,  '2026-11-27', 2,  4),
(6,  '2026-12-04', 8,  5),
(7,  '2026-12-11', 4,  6),
(8,  '2026-12-19', 6,  7),
(9,  '2026-12-24', 3,  8),
(10, '2026-12-31', 10, 9);

INSERT INTO `Orders` (`OrderID`, `OrderDate`, `Quantity`, `TotalCost`, `OrdersCustomerID`, `ItemID`) VALUES
(1,  '2026-10-05', 2, 180.00, 1,  1),
(2,  '2026-10-18', 4, 320.00, 2,  2),
(3,  '2026-11-02', 1,  75.00, 3,  3),
(4,  '2026-11-14', 3, 255.00, 1,  4),
(5,  '2026-11-27', 2, 220.00, 4,  5),
(6,  '2026-12-04', 5, 600.00, 5,  6),
(7,  '2026-12-11', 2, 140.00, 6,  7),
(8,  '2026-12-14', 6, 510.00, 7,  8),
(9,  '2026-12-15', 1,  95.00, 2,  1),
(10, '2026-12-16', 3, 240.00, 10, 2);

INSERT INTO `Deliveries` (`DeliveryID`, `DeliveryStatus`, `DeliveryDate`, `OrderID`, `EmployeeID`) VALUES
(1,  'Delivered',   '2026-10-05 20:15:00', 1,  1),
(2,  'Delivered',   '2026-10-18 13:40:00', 2,  2),
(3,  'Delivered',   '2026-11-02 19:05:00', 3,  3),
(4,  'Delivered',   '2026-11-14 21:10:00', 4,  1),
(5,  'Cancelled',   NULL,                  5,  4),
(6,  'Delivered',   '2026-12-04 20:50:00', 6,  5),
(7,  'Delivered',   '2026-12-11 12:30:00', 7,  2),
(8,  'Delivered',   '2026-12-14 19:45:00', 8,  7),
(9,  'In Transit',  NULL,                  9,  3),
(10, 'Pending',     NULL,                  10, 9);

COMMIT;