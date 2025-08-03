import { Customer, CustomerInput } from '../models/customer.model';

import {v4 as uuidv4} from 'uuid';

export const create = async (name: string, email: string, country: string): Promise<object> => {
  let id = uuidv4();

  const customerInput: CustomerInput = {
    id,
    name,
    email,
    country
  };

  const customerCreated = await Customer.create(customerInput);

  let response = {
    id: customerCreated.id,
    name: customerCreated.name,
    email: customerCreated.email,
    country: customerCreated.country
  }

  console.log("User %s created in DocumentDB with ID %s", response.name, response.id);  
  return response;
} 

export const findAll = async (): Promise<object> => {
  return await Customer.find().sort('-createdAt').exec();
}

export const find = async (id: string): Promise<any> => {
  return await Customer.findOne({ id: id }).exec();
}

export const update = async (id: string, name: string, email: string, country: string): Promise<any> => {
  await Customer.updateOne({ id: id }, { name, email, country });
  return await Customer.findOne({ id: id }).exec();
}

export const remove = async (id: string): Promise<null | void> => {
  await Customer.findOneAndDelete({ id: id }).exec();
}
