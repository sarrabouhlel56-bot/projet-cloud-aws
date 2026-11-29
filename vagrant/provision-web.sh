#!/bin/bash
apt-get update -y
apt-get install -y curl mysql-client
curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
apt-get install -y nodejs

mkdir -p /home/vagrant/app && cd /home/vagrant/app
npm init -y
npm install express mysql2

cat > server.js << 'EOF'
const express = require('express');
const mysql = require('mysql2');
const app = express();

const db = mysql.createConnection({
  host: process.env.DB_HOST,
  user: process.env.DB_USER,
  password: process.env.DB_PASS,
  database: process.env.DB_NAME
});

app.get('/', (req, res) => res.send('App OK'));
app.get('/users', (req, res) => {
  db.query('SELECT * FROM users', (err, rows) =>
    err ? res.status(500).json({ error: err.message }) : res.json(rows));
});

app.listen(3000, '0.0.0.0', () => console.log('Serveur sur le port 3000'));
EOF

chown -R vagrant:vagrant /home/vagrant/app
sudo -u vagrant bash -c "cd /home/vagrant/app && DB_HOST=192.168.56.11 DB_USER=appuser DB_PASS='MotDePasse123!' DB_NAME=appdb nohup node server.js > /home/vagrant/app.log 2>&1 &"