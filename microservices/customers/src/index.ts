import * as dotenv from "dotenv";
import express from "express";
import cors from "cors";
import helmet from "helmet";
import morgan from "morgan";

import { connectToDatabase } from '././db.connection';

import { customersRouter } from "./controllers/customers.controller";
import { healthRouter } from "./controllers/health.controller";

import { errorHandler } from "./middleware/error.middleware";
import { notFoundHandler } from "./middleware/not-found.middleware";

dotenv.config();

if (!process.env.PORT) {
  process.exit(1);
}

const PORT: number = parseInt(process.env.PORT as string, 10);
const app = express();

app.use(helmet());
app.use(cors());
app.use(morgan("combined", {
  skip: function (req, res) {
    if (req.url == '/customers/health') {
      return true;
    } else {
      return false;
    }
  }
}));

app.use(express.urlencoded({ extended: true }));
app.use(express.json());

app.use("/", customersRouter)
app.use("/", healthRouter)

app.use(errorHandler);
app.use(notFoundHandler);

app.listen(PORT, async () => {
  await connectToDatabase();
  console.log("Database connected...");

  console.log(`Listening on port ${PORT}`);
});
