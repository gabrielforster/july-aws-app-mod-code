import express, { Request, Response } from "express";

import * as HealthService from "../services/health.service"

export const healthRouter = express.Router();

healthRouter.get("/customers/health", async (req: Request, res: Response) => {
  try {
    const payload: object = await HealthService.ping();
    res.status(200).send(payload);
  } catch (e) {
    res.status(500).send(e.message);
  }
});
