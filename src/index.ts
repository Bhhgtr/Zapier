import express from "express";
import "dotenv/config";
import { Pool } from "pg";
import { PrismaPg } from "@prisma/adapter-pg";
import { PrismaClient } from "@prisma/client";

// Create a pg connection pool
const pool = new Pool({
  connectionString: process.env.DATABASE_URL,
});

// Pass it to PrismaClient via the adapter
const adapter = new PrismaPg(pool);
const client = new PrismaClient({ adapter });

const app = express();
app.use(express.json());

app.post("/hooks/catch/:userId/:zapId", async (req, res) => {
  const userId = req.params.userId;
  const zapId = req.params.zapId;
  const body = req.body;

  await client.$transaction(async tx => {
    const run = await client.zapRun.create({
      data: {
        zapId: zapId,
        metadata: body,
      },
    });

    await client.zapRunOutBox.create({
      data: {
        zapRunId: run.id,
      },
    });
  });

  res.json({ message: "Webhook received" });
});

app.listen(3000, () => {
  console.log("Server is running on port 3000");
});