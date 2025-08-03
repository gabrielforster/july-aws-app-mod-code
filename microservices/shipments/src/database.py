import json
import logging
import pymysql
from decimal import * 

from secretsmanager import get_rds_secrets

logger = logging.getLogger()
logger.setLevel(logging.INFO)

def get_connection():  
  try:
    rds_credentials = get_rds_credentials()
    conn = pymysql.connect(
      host=rds_credentials["host"], 
      port=rds_credentials["port"],
      user=rds_credentials["username"], 
      passwd=rds_credentials["password"], 
      db=rds_credentials["database"], 
      connect_timeout=5
    )
  except pymysql.MySQLError as e:
    logger.error("ERROR: Unexpected error: Could not connect to MySQL instance.")
    logger.error(e)
    
  logger.info("SUCCESS: Connection to RDS for MySQL instance succeeded")  
  return conn

def save_shipment(shipment_id: str, payment_id: str, order_id: str, customer_id: str, status: str, total: Decimal):
  conn = get_connection()
  sql_insert = f"INSERT INTO shipments (shipment_id, payment_id, order_id, customer_id, status, total) VALUES ('{shipment_id}', '{payment_id}', '{order_id}', '{customer_id}', '{status}', {total})"
  
  with conn.cursor() as cur:
    cur.execute(sql_insert)
    conn.commit()
  conn.commit()
    
  response_shipment = {
    "shipmentId": shipment_id       
  }
  
  print(f"Shipment with ID id {shipment_id} for the order id {order_id} and payment id {payment_id} was saved to RDS");
  conn.close()
  return json.dumps(response_shipment)

def find_shipment_by_id(shipment_id: str):
  conn = get_connection()
  sql_select = f"SELECT shipment_id, payment_id, order_id, customer_id, status, total FROM shipments WHERE shipment_id = '{shipment_id}'"
  
  with conn.cursor() as cur:
    cur.execute(sql_select)
    response_shipment = {}  
    
    for row in cur:
      response_shipment = {
        "id": row[0],
        "paymentId": row[1],
        "orderId": row[2],
        "customerId": row[3],
        "status": row[4],
        "total": row[5]        
      }
    conn.close()  
    print(f"Shipment with ID {shipment_id} found in RDS")
    return json.dumps(response_shipment, cls=DecimalEncoder)  

def find_shipments():
  results = []
  conn = get_connection()
  sql_select = f"SELECT shipment_id, payment_id, order_id, customer_id, status, total FROM shipments"
  
  with conn.cursor() as cur:
    cur.execute(sql_select)
    
    for row in cur:      
      response_shipment = {
        "id": row[0],
        "paymentId": row[1],
        "orderId": row[2],
        "customerId": row[3],
        "status": row[4],
        "total": row[5]        
      }
      results.append(response_shipment)      
    conn.close()  
  
  print(f"Listing all shipments in RDS")
  return json.dumps(results, cls=DecimalEncoder)  
  
def get_rds_credentials():
  rds_secret = get_rds_secrets()
  return json.loads(rds_secret)

class DecimalEncoder(json.JSONEncoder):
  def default(self, obj):
    if isinstance(obj, Decimal):
      return str(obj)
    return json.JSONEncoder.default(self, obj)