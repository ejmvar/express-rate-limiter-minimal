const { createApp } = require('./app');

// allows port from environment
const port = Number(process.env.PORT) || 3000;

createApp().listen(port, () => {
  console.log(`Rate limiter server listening on port ${port}`);
});
