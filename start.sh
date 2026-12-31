#!/bin/bash

# MariaDB (MySQL) सर्व्हिस सुरू करा
service mariadb start

# सर्व्हिस पूर्ण सुरू होण्यासाठी ५ सेकंद थांबा
sleep 5

# root युजरचा पासवर्ड 'root' सेट करा आणि डेटाबेस तयार करा
mysql -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED VIA mysql_native_password USING PASSWORD('root'); FLUSH PRIVILEGES;"
mysql -u root -proot -e "CREATE DATABASE IF NOT EXISTS kiraneventmanagement;"

# जर .sql फाईल असेल तर ती डेटाबेसमध्ये इम्पोर्ट करा
if [ -f /tmp/db.sql ]; then
    mysql -u root -proot kiraneventmanagement < /tmp/db.sql
fi

# Tomcat सर्व्हर सुरू करा
catalina.sh run
