import { 
  SecretsManagerClient, 
  GetSecretValueCommand 
} from "@aws-sdk/client-secrets-manager";

const client = new SecretsManagerClient();

const getSecret = async (secretName: string): Promise<any> => {
  const response = await client.send(
    new GetSecretValueCommand({
      SecretId: secretName,
    }),
  );

  return JSON.parse(response.SecretString!);
}

export { getSecret };
