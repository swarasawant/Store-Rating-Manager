const { getConnection } = require('./dbConfig');

async function testConnection() {
  try {
    const connection = await getConnection();
    console.log('Connected to Oracle DB successfully.');
    await connection.close();
  } catch (err) {
    console.error('Connection error:', err);
  }
}

testConnection();