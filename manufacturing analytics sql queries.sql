create database manufacturing_project;
use manufacturing_project;
CREATE TABLE manufacturing_data (
    `Buyer` VARCHAR(100),
    `Cust Code` VARCHAR(50),
    `Cust Name` VARCHAR(100),
    `Delivery Period` VARCHAR(50),
    `Department Name` VARCHAR(100),
    `Designer` VARCHAR(10),
    `Doc Date` VARCHAR(50),
    `Doc Num` VARCHAR(50),
    `EMP Code` VARCHAR(20),
    `Emp Name` VARCHAR(100),
    `Per day Machine Cost` DECIMAL(15,4),
    `Press Qty` INT,
    `Processed Qty` INT,
    `Produced Qty` INT,
    `Rejected Qty` INT,
    `Repeat` VARCHAR(10),
    `today Manufactured qty` INT,
    `TotalQty` INT,
    `TotalValue` DECIMAL(15,2),
    `WO Qty` INT,
    `Machine Code` VARCHAR(20),
    `Operation Name` VARCHAR(100),
    `Operation Code` VARCHAR(20),
    `Item Code` VARCHAR(100),
    `Item Name` TEXT
);

-- Manufacture Qty
select sum(`Produced Qty`) from manufacturing_data;

-- Rejected Qty
select sum(`Rejected Qty`) from manufacturing_data;

-- processed Qty
select sum(`processed Qty`) from manufacturing_data;

-- wastage Qty
select (sum(`Rejected Qty`)/sum(`Processed Qty`)) as `Wastage Qty` from manufacturing_data;

-- Employee wise rejected qty
select `Emp Name`,sum(`Rejected Qty`)  from manufacturing_data group by `Emp Name` order by `Emp Name` asc;

-- Machine wise rejected qty
select `Machine code`,sum(`Rejected Qty`) from manufacturing_data group by `Machine code` order by `Machine code` desc;

-- Production comparision trend
SELECT  YEAR(STR_TO_DATE(`Doc Date`, '%d-%m-%Y')) AS Year,
MONTH(STR_TO_DATE(`Doc Date`, '%d-%m-%Y')) AS Month_Number,
MONTHNAME(STR_TO_DATE(`Doc Date`, '%d-%m-%Y')) AS Month_Name,
SUM(`Produced Qty`) AS Total_Produced_Qty
FROM manufacturing_data GROUP BY Year, Month_Number, Month_Name ORDER BY Year, Month_Number;

-- Manufacture vs Rejected 
select sum(`Produced Qty`) as Produced_qty,sum(`Rejected Qty`) as Rejected_qty from manufacturing_data;

-- Department wise manufacture vs rejected
select `Department Name`,sum(`Produced Qty`) as Produced_Qty,sum(`Rejected Qty`) as Rejected_Qty from manufacturing_data group by `Department Name`;
