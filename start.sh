#!/bin/bash

# MariaDB (MySQL) सर्व्हिस सुरू करा
service mariadb start
sleep 5

# root युजरचा पासवर्ड 'root' सेट करा आणि डेटाबेस तयार करा
mysql -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED VIA mysql_native_password USING PASSWORD('root'); FLUSH PRIVILEGES;"
mysql -u root -proot -e "CREATE DATABASE IF NOT EXISTS kiraneventmanagement;"

# डेटाबेसमध्ये सर्व ९ टेबल्स आणि डिफॉल्ट Admin युजर तयार करा
mysql -u root -proot kiraneventmanagement << 'EOF'
CREATE TABLE IF NOT EXISTS adminlogin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100),
    password VARCHAR(100)
);

INSERT INTO adminlogin (username, password)
SELECT 'admin', 'admin' WHERE NOT EXISTS (SELECT 1 FROM adminlogin WHERE username = 'admin');

CREATE TABLE IF NOT EXISTS customerlogin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    emailid VARCHAR(100),
    mobileno VARCHAR(20),
    password VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS caterers (
    CaterId INT AUTO_INCREMENT PRIMARY KEY,
    CaterName VARCHAR(150),
    Address VARCHAR(255),
    ContactNumber VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS venuemanage (
    VenueId INT AUTO_INCREMENT PRIMARY KEY,
    VenueName VARCHAR(150),
    VenuePlace VARCHAR(255),
    VenueCost VARCHAR(50),
    VenueContact VARCHAR(30),
    Images VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS foodmanage (
    FoodId INT AUTO_INCREMENT PRIMARY KEY,
    FoodName VARCHAR(150),
    FoodCost VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS equipmentmanage (
    EqId INT AUTO_INCREMENT PRIMARY KEY,
    EqName VARCHAR(150),
    EqCost VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS book (
    BookId INT AUTO_INCREMENT PRIMARY KEY,
    date VARCHAR(50),
    eventtype VARCHAR(100),
    venuename VARCHAR(150),
    venuecost VARCHAR(50),
    guest VARCHAR(50),
    catername VARCHAR(150),
    fooditems TEXT,
    foodcost VARCHAR(50),
    eqitems TEXT,
    eqcost VARCHAR(50),
    totalcost VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS payment (
    PaymentId INT AUTO_INCREMENT PRIMARY KEY,
    bookid INT,
    totalcost VARCHAR(50),
    cardname VARCHAR(150),
    cardnumber VARCHAR(50),
    expiry VARCHAR(20),
    cvv VARCHAR(10),
    status VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS feedback (
    id INT AUTO_INCREMENT PRIMARY KEY,
    CustomerName VARCHAR(150),
    Email VARCHAR(150),
    Rating VARCHAR(20),
    Comments TEXT,
    Date VARCHAR(50)
);
EOF

# Tomcat सर्व्हर सुरू करा
exec catalina.sh run
