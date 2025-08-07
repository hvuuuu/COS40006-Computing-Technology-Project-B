import session from 'express-session';
import { createClient } from 'redis';
import { RedisStore } from 'connect-redis';
import dotenv from 'dotenv';

dotenv.config();

const redisClient = createClient({
    url: process.env.REDIS_URL,
});

redisClient.connect()
    .then(() => console.log('Connected to Redis successfully'))
    .catch(console.error);

const store = new RedisStore({
    client: redisClient,
});

const sessionMiddleware = session({
    store: store,
    secret: process.env.SESSION_SECRET,
    resave: false,
    saveUninitialized: true,
    cookie: {
        secure: false,
        httpOnly: true,
        maxAge: 3600000,
    },
});

export default sessionMiddleware;