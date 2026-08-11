const express = require('express');
const { createRateLimiter } = require('./rateLimiter');

const createApp = ({ rateLimiter = createRateLimiter() } = {}) => {
  const app = express();

  app.use(rateLimiter);

  app.get('/', (req, res) => {
    res.json({ currentDateTime: new Date().toISOString() });
  });

  return app;
};

module.exports = { createApp };
