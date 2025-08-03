import sys
import logging
import pymysql
import json
import os

import boto3
from botocore.exceptions import ClientError

logger = logging.getLogger()
logger.setLevel(logging.INFO)

def lambda_handler(event, context):
    """
    This function loads the proper data into DynamoDB, Aurora and RDS
    """
        
    response_payments = provision_payments_table()
    logger.info(response_payments)
    
    response_shipments = provision_shipments_table()
    logger.info(response_shipments)
    
    response_products = insert_produtct_to_ddb_table()
    logger.info(response_products)
    
    return "Lambda executed properly"

def insert_produtct_to_ddb_table():
    """Insert products into DDB table"""
    
    dynamodb = boto3.resource('dynamodb')
    table = dynamodb.Table(os.environ['ECOM_DDB_TABLE_NAME'])
    
    product1 = table.put_item(
        Item={
            'pk': 'p#1dec8c49-ac9b-4427-b9d1-594664344a12',
            'sk': 'p#1dec8c49-ac9b-4427-b9d1-594664344a12',
            'gsi1-pk': 'product',
            'gsi1-sk': 'p#1dec8c49-ac9b-4427-b9d1-594664344a12',            
            'entityType': 'product',
            'name': 'cellphone',
            'description': 'Smartphone with 64GB memory',
            'price': 250
        }
    )
    
    product2 = table.put_item(
        Item={
            'pk': 'p#951ac28c-3376-4782-839e-4a7c02733884',
            'sk': 'p#951ac28c-3376-4782-839e-4a7c02733884',
            'gsi1-pk': 'product',
            'gsi1-sk': 'p#951ac28c-3376-4782-839e-4a7c02733884',            
            'entityType': 'product',
            'name': 'laptop',
            'description': '15 inch laptop',
            'price': 1500
        }
    )
    
    product3 = table.put_item(
        Item={
            'pk': 'p#3a19b681-ed91-4730-abf5-d3b790b27e7b',
            'sk': 'p#3a19b681-ed91-4730-abf5-d3b790b27e7b',
            'gsi1-pk': 'product',
            'gsi1-sk': 'p#3a19b681-ed91-4730-abf5-d3b790b27e7b',            
            'entityType': 'product',
            'name': 'book',
            'description': 'Horror series book',
            'price': 90 
        }
    )
        
    return "Products inserted into DDB table successfully"

def provision_payments_table():
    """Provision the payments table in Aurora"""

    conn = get_aurora_connection()
    sql = "CREATE TABLE IF NOT EXISTS payments (payment_id varchar(255) NOT NULL, order_id varchar(255) NOT NULL, customer_id varchar(255) NOT NULL, status varchar(255), total decimal(20,2), PRIMARY KEY (payment_id));"

    with conn.cursor() as cur:
        cur.execute(sql)
        conn.commit()
    conn.close()  
    return "Payments table created successfully"

def provision_shipments_table():
    """Provision the shipments table in RDS"""

    conn = get_rds_connection()
    sql = "CREATE TABLE IF NOT EXISTS shipments (shipment_id varchar(255) NOT NULL, payment_id varchar(255) NOT NULL, order_id varchar(255) NOT NULL, customer_id varchar(255) NOT NULL, status varchar(255), total decimal(20,2), PRIMARY KEY (shipment_id));"

    with conn.cursor() as cur:
        cur.execute(sql)
        conn.commit()
    conn.close()  
    return "Shipments table created successfully"

def get_rds_connection():  
    try:
        rds_credentials = get_rds_shipments_secrets()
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

def get_aurora_connection():  
    try:
        aurora_credentials = get_aurora_payments_secrets()
        conn = pymysql.connect(
            host=aurora_credentials["host"], 
            port=aurora_credentials["port"],
            user=aurora_credentials["username"], 
            passwd=aurora_credentials["password"], 
            db=aurora_credentials["database"], 
            connect_timeout=5
        )
    except pymysql.MySQLError as e:
        logger.error("ERROR: Unexpected error: Could not connect to MySQL instance.")
        logger.error(e)
    
    logger.info("SUCCESS: Connection to Aurora for MySQL instance succeeded")  
    return conn

def get_rds_shipments_secrets():
    """Retrieve the payload for the RDS credentials version if one exists"""

    session = boto3.session.Session();
    client = session.client(service_name='secretsmanager')

    rds_secret_name = os.environ['ECOM_DB_SHIP_SECRET_NAME']

    try:
        get_secret_value_response = client.get_secret_value(SecretId=rds_secret_name)
    except ClientError as e:
        raise e

    return json.loads(get_secret_value_response['SecretString'])    

def get_aurora_payments_secrets():
    """Retrieve the payload for the Aurora credentials version if one exists"""

    session = boto3.session.Session();
    client = session.client(service_name='secretsmanager')

    rds_secret_name = os.environ['ECOM_DB_PAY_SECRET_NAME']

    try:
        get_secret_value_response = client.get_secret_value(SecretId=rds_secret_name)
    except ClientError as e:
        raise e

    return json.loads(get_secret_value_response['SecretString'])