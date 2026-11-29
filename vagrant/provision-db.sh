#!/bin/bash
apt-get update -y
DEBIAN_FRONTEND=noninteractive apt-get install -y mysql-server
sed -i 's/^bind-address.*/bind-address = 0.0.0.0/' /etc/mysql/mysql.conf.d/mysqld.cnf
systemctl restart mysql

mysql -e "CREATE DATABASE IF NOT EXISTS appdb;"
mysql -e "CREATE USER IF NOT EXISTS 'appuser'@'192.168.56.%' IDENTIFIED BY 'MotDePasse123!';"
mysql -e "GRANT ALL PRIVILEGES ON appdb.* TO 'appuser'@'192.168.56.%';"
mysql -e "FLUSH PRIVILEGES;"
mysql -e "USE appdb; CREATE TABLE IF NOT EXISTS users (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(50));"
mysql -e "USE appdb; INSERT INTO users (name) SELECT 'Sarra' WHERE NOT EXISTS (SELECT 1 FROM users);"
mysql -e "USE appdb; INSERT INTO users (name) SELECT 'Test' WHERE (SELECT COUNT(*) FROM users) < 2;"