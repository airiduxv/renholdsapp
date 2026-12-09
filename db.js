import mysql from 'mysql2/promise';
import db from './db.js';

// Kobler til databasen med verdiene fra .env
const db = mysql.createPool({
  host: process.env.DB_HOST,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
});

// Sjekker at tilkoblingen virker når serveren starter
try {
  await db.query('SELECT 1');
  console.log('Koblet til databasen');
} catch (error) {
  console.error('Klarte ikke å koble til databasen:', error.message);
  process.exit(1);
}

export default db;