const words = require('../data/words.json');

/**
 * GET /words
 * Returns all available vocabulary words.
 */
const getWords = (_req, res) => {
  res.status(200).json(words);
};

module.exports = { getWords };
