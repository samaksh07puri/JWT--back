import express from "express";
import { prisma } from "../db.js";

const router = express.Router();

router.get("/details", async (req, res) => {
  try {
    const details = await prisma.details.findMany({
      select: { id: true, name: true, email: true, age: true },
    });
    res.json(details);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Internal server error" });
  }
});

router.post("/details", async (req, res) => {
  const { name, email, age } = req.body;

  if (!name || !email || !age) {
    return res.status(400).json({ error: "Name, email, and age are required" });
  }

  try {
    const newDetail = await prisma.details.create({
      data: {
        name,
        email,
        age: parseInt(age),
      },
    });
    res.status(201).json(newDetail);
  } catch (error) {
    console.error("Submit Error:", error);
    res.status(500).json({ error: "Internal server error" });
  }
});

router.put("/details/:id", async (req, res) => {
  const { id } = req.params;
  const { name, email, age } = req.body;

  try {
    const updatedDetail = await prisma.details.update({
      where: { id: parseInt(id) },
      data: {
        name,
        email,
        age: parseInt(age),
      },
    });
    res.json(updatedDetail);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Internal server error" });
  }
});

router.delete("/details/:id", async (req, res) => {
  const { id } = req.params;

  try {
    await prisma.details.delete({ where: { id: parseInt(id) } });
    res.json({ message: "Deleted successfully" });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Internal server error" });
  }
});

export default router;
