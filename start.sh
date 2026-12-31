#!/bin/bash

# MariaDB (MySQL) सर्व्हिस सुरू करा
service mariadb start
sleep 5

# root युजरचा पासवर्ड 'root' सेट करा आणि डेटाबेस तयार करा
mysql -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED VIA mysql_native_password USING PASSWORD('root'); FLUSH PRIVILEGES;"
mysql -u root -proot -e "CREATE DATABASE IF NOT EXISTS kiraneventmanagement;"

# डेटाबेसमध्ये टेबल्स तयार करा
mysql -u root -proot kiraneventmanagement << 'EOF'
CREATE TABLE IF NOT EXISTS customerlogin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    emailid VARCHAR(100),
    mobileno VARCHAR(20),
    password VARCHAR(100)
);
EOF

# Tomcat सर्व्हर सुरू करा
catalina.sh run
