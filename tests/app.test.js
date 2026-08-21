const request = require("supertest");
const app = require("../src/app");

describe("API", () => {
  test("GET /health should return status ok", async () => {
    const response = await request(app)
      .get("/health");

    expect(response.statusCode).toBe(200);
    expect(response.body.status).toBe("ok");
  });

  test("GET /tasks should return tasks", async () => {
    const response = await request(app)
      .get("/tasks");

    expect(response.statusCode).toBe(200);
    expect(Array.isArray(response.body)).toBe(true);
  });

  test("POST /tasks should create a task", async () => {
    const response = await request(app)
      .post("/tasks")
      .send({
        title: "Aprender CI/CD"
      });

    expect(response.statusCode).toBe(201);
    expect(response.body.title).toBe("Aprender CI/CD");
  });
});
