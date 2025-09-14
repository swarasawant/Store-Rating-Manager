const oracledb = require('oracledb');
require('dotenv').config();

oracledb.initOracleClient({ libDir: '/Users/harshadadhadve/instantclient' });

async function getConnection() {
    try {
        return await oracledb.getConnection({
            user: process.env.DB_USER,
            password: process.env.DB_PASSWORD,
            connectString: process.env.DB_CONNECT_STRING,
        });
    } catch (err) {
        console.error('Connection error:', err);
    }
}

module.exports = { getConnection };