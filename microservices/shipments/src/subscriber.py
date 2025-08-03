import json
import logging
import ast
import uuid

from concurrent.futures import TimeoutError

import boto3
from botocore.exceptions import ClientError

from database import save_shipment

#from schema.paymentprocessed import Marshaller
#from schema.paymentprocessed import AWSEvent
#from schema.paymentprocessed import PaymentProcessed

logger = logging.getLogger(__name__)

sqs_client = boto3.client("sqs")
queue_name = 'appmod-ecommerce-cloudnative-payments-processed-queue'

def receive_payment_processed():
  """Receives messages from SQS"""
  
  try:
    queue_url = get_queue_url(queue_name)
    
    response = sqs_client.receive_message(
        QueueUrl=queue_url,
        MessageAttributeNames=['All'],
        MaxNumberOfMessages=1,
        WaitTimeSeconds=2,
        VisibilityTimeout=30
    )
    
    for message in response.get("Messages", []):
      message_body = message["Body"]
      process_shipment(json.loads(message_body))
      delete_message(queue_url, message["ReceiptHandle"])
      
  except ClientError as error:
    logger.exception("Couldn't receive messages from queue: %s", queue_name)
    raise error    
  
def get_queue_url(queue_name: str):
  """Get URL of SQS queue"""

  try:
    response = sqs_client.get_queue_url(QueueName=queue_name)
  except ClientError as error:
    logger.exception("Couldn't get URL of queue: %s", queue_name)
    raise error

  return response['QueueUrl']  

def delete_message(queue_url, receipt_handle):
  """Delete message from the SQS queue"""
  
  sqs_client.delete_message(
      QueueUrl=queue_url,
      ReceiptHandle=receipt_handle,
  )
  
def process_shipment(message):  
  """Process the shipment logic"""
  
  #awsEvent: AWSEvent = Marshaller.unmarshall(message, AWSEvent)
  #paymentProcessed: PaymentProcessed = awsEvent.detail
  
  payment_id = message["detail"]["paymentId"]
  order_id = message["detail"]["orderId"]
  customer_id = message["detail"]["customerId"]
  total = float(message["detail"]["total"])
  
  new_shipment_id = str(uuid.uuid4())  
  save_shipment(new_shipment_id, payment_id, order_id, customer_id, "SHIPPED", total)
