// these could come from environment
const WINDOW_MS = 5000;
const MAX_REQUESTS = 5;

const createRateLimiter = ({ windowMs = WINDOW_MS, maxRequests = MAX_REQUESTS } = {}) => {
  // allows default and parameterized limits
  const users = new Map();

  return (req, res, next) => {
    const userId = req.get('userId');

    if (!userId?.trim()) {
      return res.status(400).json({ error: 'A non-blank userId header is required' });
    }

    const now = Date.now();
    let userWindow = users.get(userId);

    if (!userWindow || now >= userWindow.windowStart + windowMs) {
      // window reset for this user
      userWindow = { windowStart: now, requestCount: 0 };
      users.set(userId, userWindow);
    }

    userWindow.requestCount += 1;

    if (userWindow.requestCount > maxRequests) {
      return res.status(429).json({ error: 'Rate limit exceeded' });
    }

    next();
  };
}

module.exports = { createRateLimiter };
