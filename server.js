const express = require('express');
const cors = require('cors');
const bodyParser = require('body-parser');
const path = require('path');
const Database = require('./database/db-config');

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));
app.use(express.static(path.join(__dirname)));

// Initialize Database
const db = new Database();
db.initialize();

// Routes
const categoryRoutes = require('./api/categories');
const passRoutes = require('./api/passes');
const authRoutes = require('./api/auth');

app.use('/api/categories', categoryRoutes);
app.use('/api/passes', passRoutes);
app.use('/api/auth', authRoutes);

// Serve HTML files
app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, 'index.html'));
});

// Health check
app.get('/api/health', (req, res) => {
    res.json({ status: 'API is running' });
});

// Error handling middleware
app.use((err, req, res, next) => {
    console.error(err.stack);
    res.status(500).json({ error: 'Internal Server Error', message: err.message });
});

// Start server
app.listen(PORT, () => {
    console.log(`E-Pass Management System running on http://localhost:${PORT}`);
    console.log('Database: Connected to SQLite');
});

module.exports = app;
