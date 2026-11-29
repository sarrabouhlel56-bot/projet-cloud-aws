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
    err ? res.status(500).json(err) : res.json(rows));
});

app.listen(3000, '0.0.0.0');