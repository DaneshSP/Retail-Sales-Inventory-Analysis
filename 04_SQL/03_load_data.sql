LOAD DATA LOCAL INFILE 'C:/Users/admin/OneDrive/Personal_Details/Data_Analysis_Projects/Retail Sales & Inventory Analysis/01_Raw_Data/retail_store_inventory.csv'
INTO TABLE retail_inventory
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;