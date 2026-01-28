
CREATE TABLE IF NOT EXISTS Stores (
    store_id INT PRIMARY KEY,
    city VARCHAR(50),
    region VARCHAR(50)
);


CREATE TABLE IF NOT EXISTS Sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    sale_date DATE,
    product_id INT,
    store_id INT,
    units_sold INT,
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (store_id) REFERENCES Stores(store_id)
);
    
    