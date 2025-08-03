import boto3
from botocore.exceptions import ClientError

def get_rds_secrets():
  """Retrieve the payload for the RDS credentials version if one exists"""
  
  session = boto3.session.Session();
  client = session.client(service_name='secretsmanager')
  
  rds_secret_name = "rds-main-password"

  try:
      get_secret_value_response = client.get_secret_value(SecretId=rds_secret_name)
  except ClientError as e:
      raise e

  return get_secret_value_response['SecretString']
