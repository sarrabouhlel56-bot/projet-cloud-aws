#!/bin/bash
curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
apt-get install -y nodejs
cd /home/vagrant/app && npm install
export DB_HOST=192.168.56.11 DB_USER=appuser DB_PASS='MotDePasse123!' DB_NAME=appdb
nohup node server.js > /home/vagrant/app.log 2>&1 &