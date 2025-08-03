import mongoose, { Schema, Model, Document } from 'mongoose';

type CustomerDocument = Document & {
  id: string;
  name: string;
  email: string;  
  country: string;
};

type CustomerInput = {
  id: CustomerDocument['id'];
  name: CustomerDocument['name'];
  email: CustomerDocument['email'];
  country: CustomerDocument['country'];
};

const customersSchema = new Schema(
  {
    id: {
      type: Schema.Types.String,
      required: true,
    },
    name: {
      type: Schema.Types.String,
      required: true,
      unique: true,
    },
    email: {
      type: Schema.Types.String,
      required: true,
    },
    country: {
      type: Schema.Types.String,
      default: true,
    },
  },
  {
    collection: 'customers',
    timestamps: true,
  },
);

const Customer: Model<CustomerDocument> = mongoose.model<CustomerDocument>('Customer', customersSchema);

export { Customer, CustomerInput, CustomerDocument };
