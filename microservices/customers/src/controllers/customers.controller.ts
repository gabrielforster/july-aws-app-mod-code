import express, { Request, Response } from "express";
import * as CustomersService from "../services/customers.service"

export const customersRouter = express.Router();

customersRouter.post("/customers", async (req: Request, res: Response) => {
  console.log('Creating a new customer in DocumentDB...');
  try {  
    const { name, email, country } = req.body;

    if (!name || !email || !country) {
      return res.status(422).json({ message: 'The fields name, email, and country are required' });
    }

    const customerCreated: object = await CustomersService.create(name, email, country);
  
    return res.status(201).json({ 
      customer: customerCreated 
    });    

  } catch (e) {
    res.status(500).send(e.message);
  }
});

customersRouter.get("/customers", async (req: Request, res: Response) => {
  try {
    console.log('Getting customers from DocumentDB...');
    const customers: object = await CustomersService.findAll();
    res.status(200).json(customers);
  } catch (e) {
    res.status(500).send(e.message);
  }
});

customersRouter.get("/customers/find/:id", async (req: Request, res: Response) => {  
  const id: string = req.params.id;
  console.log('Getting customer with ID ' + id + ' from DocumentDB...');

  try {
    const customer: object = await CustomersService.find(id);

    if (!customer) {
      return res.status(404).json({ message: `Customer with id "${id}" not found.` });
    }
  
    return res.status(200).json(customer);

  } catch (e) {
    res.status(500).send(e.message);
  }
});

customersRouter.patch("/customers/:id", async (req: Request, res: Response) => {
  const id: string = req.params.id;
  const { name, email, country } = req.body;

  try {
    const customer: object = await CustomersService.find(id);

    if (!customer) {
      return res.status(404).json({ message: `Customer with id "${id}" not found.` });
    }    

    if (!name || !email || !country) {
      return res.status(422).json({ message: 'The fields name, email, and country are required' });
    }

    const customerUpdated: object = await CustomersService.update(id, name, email, country);
  
    return res.status(201).json({ 
      customer: customerUpdated 
    });    

  } catch (e) {
    res.status(500).send(e.message);
  }

});

customersRouter.delete("/customers/:id", async (req: Request, res: Response) => {
  try {
    const id: string = req.params.id;
    await CustomersService.remove(id);
    res.sendStatus(204);
  } catch (e) {
    res.status(500).send(e.message);
  }
});
