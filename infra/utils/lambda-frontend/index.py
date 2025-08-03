import logging
import os
import zipfile
import mimetypes
import boto3
from botocore.exceptions import ClientError

s3 = boto3.resource('s3')

logger = logging.getLogger()
logger.setLevel(logging.INFO)

def lambda_handler(event, context):
  """
  This function setup the SPA content into the S3 bucket
  """
  try:
    logger.info('Setting up variables...')
    
    backend_protocol = os.environ['ECOM_BACKEND_PROTOCOL']
    backend_host = os.environ['ECOM_BACKEND_HOST']
    
    logger.info('Backend Protocol: ' + backend_protocol)
    logger.info('Backend Host: ' + backend_host)
    
    bucket = event['Records'][0]['s3']['bucket']['name']
    key = event['Records'][0]['s3']['object']['key']
    
    logger.info('S3 Bucket: ' + bucket)
    logger.info('S3 Object: ' + key)
    
    content, content_to_replace, content_img = get_compressed_spa_assets(bucket, key)
    
    deploy_spa_assets_to_bucket(bucket, content)
    
    deploy_spa_images_to_bucket(bucket, content_img)
    
    deploy_and_replace_spa_assets_to_bucket(bucket, content_to_replace, backend_protocol, backend_host)
    
    delete_file_from_s3(bucket, key)

    return "Lambda executed properly"
  except Exception as ex:
      logger.error(ex)
      raise ex

def get_compressed_spa_assets(bucket, key):
  tmp_dir = '/tmp/'
  local_file_name = tmp_dir + key
  
  s3.Bucket(bucket).download_file(key, local_file_name)
  logger.info('File ' + key + ' downloaded to ' + local_file_name)
  
  logger.info('Extracting file ' + key + ' to ' + tmp_dir)
  with zipfile.ZipFile(local_file_name, 'r') as zip_ref:
    zip_ref.extractall(tmp_dir)

  logger.info('Deleting ' + local_file_name)
  os.remove(local_file_name)
  
  files = []
  files_to_replace = []
  files_other = []

  for r, d, f in os.walk(tmp_dir):
    for file in f:
      if file.startswith('app') and all(x in file for x in 'js') and '.ico' not in file:
        files_to_replace.append(os.path.join(r, file))
      elif file.endswith('.png') or file.endswith('.ico'):
        files_other.append(os.path.join(r, file))    
      else:  
        files.append(os.path.join(r, file))
  
  return files, files_to_replace, files_other

def deploy_spa_assets_to_bucket(bucket, files):
  logger.info('Starting SPA deployment to ' + bucket + ' bucket')
  try:
    for webSiteFile in files:
      with open(webSiteFile) as f:
        content = f.read()

      encoded_string = content.encode("utf-8")
      website_key = os.path.relpath(webSiteFile, '/tmp/lib')   
      guessed_mime_type = mimetypes.guess_type(webSiteFile)
    
      if website_key.startswith('../'):
        file_key = website_key[len('../'):]
      else:
        file_key = website_key
      
      logger.info('Key being uploaded to S3: ' + file_key)

      if guessed_mime_type is None:
        raise Exception("Failed to guess mimetype")
      
      mime_type = guessed_mime_type[0]  
    
      if mime_type is None:
        mime_type = 'binary/octet-stream'
    
      s3.Bucket(bucket).put_object(
        Key=file_key, 
        Body=encoded_string,
        ContentType=mime_type
      )

      logger.info(file_key + ' uploaded to ' + bucket)
    
    logger.info('SPA assets deployed successfully to ' + bucket + ' bucket')
  except ClientError as ex:     
    logger.error(ex)
    raise ex
    
def deploy_spa_images_to_bucket(bucket, files):
  logger.info('Starting SPA images deployment to ' + bucket + ' bucket')
  try:
    for webSiteFile in files:
      with open(webSiteFile, 'rb') as f:
        content = f.read()
      
      website_key = os.path.relpath(webSiteFile, '/tmp/lib')   
      guessed_mime_type = mimetypes.guess_type(webSiteFile)
    
      if website_key.startswith('../'):
        file_key = website_key[len('../'):]
      else:
        file_key = website_key
      
      logger.info('Key being uploaded to S3: ' + file_key)

      if guessed_mime_type is None:
        raise Exception("Failed to guess mimetype")
      
      mime_type = guessed_mime_type[0]  
    
      if mime_type is None:
        mime_type = 'binary/octet-stream'
    
      s3.Bucket(bucket).put_object(
        Key=file_key, 
        Body=content,
        ContentType=mime_type
      )

      logger.info(file_key + ' uploaded to ' + bucket)
    
    logger.info('SPA images assets deployed successfully to ' + bucket + ' bucket')
  except ClientError as ex:     
    logger.error(ex)
    raise ex

def deploy_and_replace_spa_assets_to_bucket(bucket, files, protocol, host):
  logger.info('Starting SPA deployment and replacing of files to ' + bucket + ' bucket')
  
  try:    
    for webSiteFile in files:
      with open(webSiteFile) as f:
        content = f.read()
      
      content = content.replace("REPLACE_ECOM_DNS", host)
      content = content.replace("REPLACE_ECOM_PROTOCOL", protocol)

      encoded_string = content.encode("utf-8")      
      website_key = os.path.relpath(webSiteFile, '/tmp/lib')    
      guessed_mime_type = mimetypes.guess_type(webSiteFile)
      
      if website_key.startswith('../'):
        file_key = website_key[len('../'):]
      else:
        file_key = website_key
      
      if guessed_mime_type is None:
        raise Exception("Failed to guess mimetype")
        
      mime_type = guessed_mime_type[0]  
      
      if mime_type is None:
        mime_type = 'binary/octet-stream'
        
      s3.Bucket(bucket).put_object(
        Key=file_key, 
        Body=encoded_string,
        ContentType=mime_type
      )

      logger.info(file_key + ' uploaded to ' + bucket)
    
    logger.info('SPA assets replaced and deployed successfully to ' + bucket + ' bucket')
  except ClientError as ex:     
    logger.error(ex)
    raise ex
  
def delete_file_from_s3(bucket, key):
  try:
    s3.Object(bucket, key).delete()
    logger.info('File ' + key + ' deleted from ' + bucket)
  except ClientError as ex:     
    logger.error(ex)
    raise ex  
