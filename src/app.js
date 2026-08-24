const express = require("express");
const helmet = require("helmet");

const app = express();

app.disable("x-powered-by");
app.use(helmet());
app.use(express.json());

const tasks = [
  {
    id: 1,
    title: "Aprender Docker",
    completed: false
  }
];

app.get("/health", (req, res) => {
  res.status(200).json({
    status: "ok"
  });
});

app.get("/tasks", (req, res) => {
  res.status(200).json(tasks);
});

app.post("/tasks", (req, res) => {
  const { title } = req.body;

  if (!title) {
    return res.status(400).json({
      error: "title is required"
    });
  }

  const task = {
    id: tasks.length + 1,
    title,
    completed: false
  };

  tasks.push(task);

  res.status(201).json(task);
});

module.exports = app;
