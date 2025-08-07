// server.js
import express from 'express';
import cors from 'cors';
import sessionMiddleware from "./middlewares/sessionMiddleware.js";
import { authAPIs } from "./routes/authRoute.js";
import { campaignAPIs } from "./routes/campaignRoute.js";
import { applicationAPIs } from './routes/applicationRoute.js';
import { influencerAPIs} from "./routes/influencerRoute.js";
import { businessAPIs } from "./routes/businessRoute.js";
import { recommendationAPIs } from './routes/recommendAlgoRoute.js';
import { tiktokAPIs } from './routes/tiktokRoute.js';

const app = express();
const port = 3000;
const host = '0.0.0.0'; // Allow connections from any IP

app.use(cors({
    origin: [
        'http://localhost:8011',                // Local development
        'http://sol1.swin.edu.vn:8011',         // Production domain  
    ],
    credentials: true // Allow credentials (cookies, authorization headers, etc.)
}));

app.use(express.json());

app.use(sessionMiddleware);

// Root URL route handler
app.get('/', (req, res) => {
    res.send('Welcome to the API');
});

//API endpoints for authentication: Login, logout, register for both influencer & business
app.use('/api', authAPIs);

//API endpoints about campaigns:
app.use('/api', campaignAPIs);

app.use ('/api', applicationAPIs);

app.use('/api', influencerAPIs);

app.use('/api', businessAPIs);

app.use('/api', recommendationAPIs);
app.use('/api', tiktokAPIs);

app.listen(port, host, () => {
    console.log(`Server is running on ${port}`);
});