require('dotenv').config();
const express = require('express');
const cors = require('cors');
const oracledb = require('oracledb');
const dbConfig = require('./dbConfig');

const app = express();
const PORT = 5000;

app.use(cors());  // Add this line

app.get('/stores', async (req, res) => {
  console.log('Stores endpoint hit');
  let connection;

  try {
    console.log('DB Config:', dbConfig);

    connection = await oracledb.getConnection(dbConfig);
    console.log('DB connection successful.');

    const result = await connection.execute('SELECT storenumber, storenumber, storenumber FROM stores');
    const stores = result.rows.map(row => ({
      store_id: row[0],
      name: row[1],
      address: row[2],
    }));

    res.json(stores);
  } catch (err) {
    console.error('DB ERROR:', err);
    res.status(500).json({ message: 'Database connection failed', error: err.message });
  } finally {
    if (connection) await connection.close();
  }
});

app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});
