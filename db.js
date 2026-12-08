require("dotenv").config();

const fs = require("fs");
const path = require("path");
const mysql = require("mysql2");

const DB_NAME = process.env.DB_NAME || "aamako_saree";

// TiDB Cloud (online database) lai SSL chahinchha.
// Render ma DB_SSL=true rakhne. Local MySQL ma rakhnu pardaina.
const ssl =
  process.env.DB_SSL === "true"
    ? { minVersion: "TLSv1.2", rejectUnauthorized: true }
    : undefined;

const baseConfig = {
  host: process.env.DB_HOST,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  port: process.env.DB_PORT || 3306,
  ssl
};

const db = mysql.createPool({
  ...baseConfig,
  database: DB_NAME,
  charset: "utf8mb4",

  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0,

  enableKeepAlive: true,
  keepAliveInitialDelay: 10000
});

// Server suru hunda database, tables ra 16 saree ko data
// aafai banauchha (pahile nai chha bhane kehi badaldaina).
// Tesaile online database ma schema.sql haath le chalaunu pardaina.
async function setupDatabase() {
  const conn = await mysql
    .createConnection({ ...baseConfig, charset: "utf8mb4" })
    .promise();

  try {
    await conn.query(
      `CREATE DATABASE IF NOT EXISTS \`${DB_NAME}\`
       DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci`
    );
    await conn.query(`USE \`${DB_NAME}\``);

    const sql = fs
      .readFileSync(path.join(__dirname, "schema.sql"), "utf8")
      .split("\n")
      .filter((line) => !line.trim().startsWith("--"))
      .join("\n");

    const statements = sql
      .split(/;\s*(?:\n|$)/)
      .map((s) => s.trim())
      .filter(Boolean)
      .filter((s) => !/^(CREATE DATABASE|USE)\b/i.test(s));

    for (const statement of statements) {
      await conn.query(statement);
    }

    console.log("MySQL connected! Database ready:", DB_NAME);
  } finally {
    await conn.end();
  }
}

db.ready = setupDatabase().catch((err) => {
  console.log("Database connection failed:", err.message);
});

module.exports = db;
