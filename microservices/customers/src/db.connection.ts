import mongoose, { ConnectionOptions } from 'mongoose';

import { getSecret } from './aws/secrets-manager';

mongoose.Promise = global.Promise;

const connectToDatabase = async (): Promise<void> => {
  const docDbCreds = await getSecret('docdb-main-password');
  const dbHost = docDbCreds.host;
  const dbPort = docDbCreds.port;
  const dbName = docDbCreds.database;
  const dbUser = docDbCreds.username;
  const dbPass = docDbCreds.password; 

  const options: ConnectionOptions = { 
    useNewUrlParser: true, 
    useFindAndModify: false, 
    useCreateIndex: true, 
    useUnifiedTopology: true 
  };

  await mongoose.connect(`mongodb://${dbUser}:${dbPass}@${dbHost}:${dbPort}/${dbName}?retryWrites=false`, options);
};

export { connectToDatabase };
