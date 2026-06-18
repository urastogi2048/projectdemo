const app = require('./src/app');

const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
  console.log(`LingoBreeze API running on port ${PORT}`);
});
