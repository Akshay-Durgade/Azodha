const express = require("express");

const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.json());

// GET /
app.get("/", (req, res) => {
  res.status(200).type("text/plain").send("Welcome to Azodha's project created by Akshay Durgade");
});

// GET /health
app.get("/health", (req, res) => {
  res.status(200).json({
    status: "ok",
    uptime: process.uptime(),
    timestamp: new Date().toISOString(),
  });
});

// GET /predict
app.get("/predict", (req, res) => {
  res.status(200).json({
    score: 0.75,
  });
});

app.listen(PORT, () => {
  console.log(`🚀 Server is running on http://localhost:${PORT}`);
  console.log(`   GET /        → welcome message`);
  console.log(`   GET /health  → health check`);
  console.log(`   GET /predict → prediction score`);
});
