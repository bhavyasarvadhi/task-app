import express from "express";
import authRouter from "./routes/auth";

const app = express();

app.use(express.json());
app.use(express.urlencoded({ extended: true }));

app.use("/auth", authRouter);

app.get("/", (req, res) => {
  res.send("Hello, Worldsassdaadasvg!");
});

const PORT = 8000;
app.listen(PORT, () => {
  console.log(`✅ Server is running on port ${PORT}`);
});
  