"use strict";

require("dotenv").config();
const { MongoClient } = require("mongodb");

async function main() {
  const uri = process.env.MONGODB_URI;
  if (!uri) throw new Error("Set MONGODB_URI in the environment or .env file.");

  const client = new MongoClient(uri);

  try {
    await client.connect();
    const db = client.db(process.env.MONGODB_DATABASE || "web_assignments");
    const users = db.collection("users");

    const result = await users.aggregate([
      {
        $match: {
          city: { $type: "string", $ne: "" },
          age: { $type: "number", $gte: 0 }
        }
      },
      {
        $group: {
          _id: "$city",
          averageAge: { $avg: "$age" },
          userCount: { $sum: 1 }
        }
      },
      {
        $project: {
          _id: 0,
          city: "$_id",
          averageAge: { $round: ["$averageAge", 2] },
          userCount: 1
        }
      },
      { $sort: { city: 1 } }
    ]).toArray();

    console.table(result);
  } finally {
    await client.close();
  }
}

main().catch((error) => {
  console.error("Aggregation failed:", error.message);
  process.exitCode = 1;
});
