import mysql from 'mysql2';
import dotenv from 'dotenv';

dotenv.config();

const connectionConfig = {
    host: process.env.DB_HOST,
    user: process.env.DB_USER,
    password: process.env.DB_PWD,
    database: process.env.DB_NAME,
    charset: process.env.DB_CHARSET,
};

let connection;

function handleDisconnect() {
    connection = mysql.createConnection(connectionConfig);

    connection.connect((err) => {
        if (err) {
            console.error('Database connection failed:', err.stack);
            setTimeout(handleDisconnect, 5000);
            return;
        }
        console.log('Connected to database');
    });

    connection.on('error', (err) => {
        if (err.code === 'PROTOCOL_CONNECTION_LOST' || err.code === 'ETIMEDOUT') {
            handleDisconnect();
        } else {
            throw err;
        }
    });
}

handleDisconnect();

export default connection;
