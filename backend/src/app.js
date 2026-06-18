const express = require('express');
const cors = require('cors');
const wordRoutes = require('./routes/word_routes');

const app = express();

// Middleware
app.use(cors());
app.use(express.json());

// Routes
app.use(wordRoutes);

// Health check
app.get('/', (_req, res) => {
  res.json({ status: 'ok', service: 'LingoBreeze API' });
});

module.exports = app;
