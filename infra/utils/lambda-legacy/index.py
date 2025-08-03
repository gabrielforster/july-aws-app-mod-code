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
    This function loads the proper data into Aurora
    """
        
    response_customers = provision_customers_table()
    logger.info(response_customers)
    
    response_products = provision_products_table()
    logger.info(response_products)
    
    response_orders = provision_orders_table()
    logger.info(response_orders)
    
    response_order_items = provision_order_items_table()
    logger.info(response_order_items)
    
    response_payments = provision_payments_table()
    logger.info(response_payments)
    
    response_shipments = provision_shipments_table()
    logger.info(response_shipments)
    
    insert_products = insert_products_into_products_table()
    logger.info(insert_products)
    
    return "Lambda executed properly"

def provision_customers_table():
    """Provision the customers table in Aurora"""

    conn = get_aurora_connection()
    sql = "CREATE TABLE IF NOT EXISTS customers (customer_id varchar(255) NOT NULL, name varchar(255) NOT NULL, email varchar(255) NOT NULL, country varchar(255) NOT NULL, PRIMARY KEY (customer_id));"

    with conn.cursor() as cur:
        cur.execute(sql)
        conn.commit()
    conn.close()  
    return "Customers table created successfully"

def provision_products_table():
    """Provision the products table in Aurora"""

    conn = get_aurora_connection()
    sql = "CREATE TABLE IF NOT EXISTS products (product_id varchar(255) NOT NULL, name varchar(255) NOT NULL, description varchar(255) NOT NULL, price decimal(20,2), PRIMARY KEY (product_id));"

    with conn.cursor() as cur:
        cur.execute(sql)
        conn.commit()
    conn.close()  
    return "Products table created successfully"

def provision_orders_table():
    """Provision the orders table in Aurora"""

    conn = get_aurora_connection()
    sql = "CREATE TABLE IF NOT EXISTS orders (order_id varchar(255) NOT NULL, status varchar(255) NOT NULL, price decimal(20,2), customer_id varchar(255) NOT NULL, PRIMARY KEY (order_id));"

    with conn.cursor() as cur:
        cur.execute(sql)
        conn.commit()
    conn.close()  
    return "Orders table created successfully"

def provision_order_items_table():
    """Provision the order items table in Aurora"""

    conn = get_aurora_connection()
    sql = "CREATE TABLE IF NOT EXISTS order_items (order_id varchar(255) NOT NULL, product_id varchar(255) NOT NULL, price decimal(20,2), PRIMARY KEY (order_id, product_id), FOREIGN KEY (order_id) REFERENCES orders(order_id), FOREIGN KEY (product_id) REFERENCES products(product_id));"

    with conn.cursor() as cur:
        cur.execute(sql)
        conn.commit()
    conn.close()  
    return "Order Items table created successfully"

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

    conn = get_aurora_connection()
    sql = "CREATE TABLE IF NOT EXISTS shipments (shipment_id varchar(255) NOT NULL, payment_id varchar(255) NOT NULL, order_id varchar(255) NOT NULL, customer_id varchar(255) NOT NULL, status varchar(255), total decimal(20,2), PRIMARY KEY (shipment_id));"

    with conn.cursor() as cur:
        cur.execute(sql)
        conn.commit()
    conn.close()  
    return "Shipments table created successfully"

def insert_products_into_products_table():
    """Insert sample products into products table"""

    conn = get_aurora_connection()
    sql = "INSERT INTO products (product_id, name, description, price) VALUES (%s, %s, %s, %s)"
    
    val = [
        ('1dec8c49-ac9b-4427-b9d1-594664344a12', 'cellphone', 'Smartphone with 64GB memory', 250),
        ('951ac28c-3376-4782-839e-4a7c02733884', 'laptop', '15 inch laptop', 1500),
        ('3a19b681-ed91-4730-abf5-d3b790b27e7b', 'book', 'Horror series book', 90)
    ]
    
    with conn.cursor() as cur:
        cur.executemany(sql, val)
        conn.commit()
    conn.close()  
    return "Products inserted successfully"

def get_aurora_connection():  
    try:
        aurora_credentials = get_aurora_ecommerce_secrets()
        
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

def get_aurora_ecommerce_secrets():
    """Retrieve the payload for the Aurora credentials version if one exists"""

    session = boto3.session.Session();
    client = session.client(service_name='secretsmanager')
    rds_secret_name = os.environ['ECOM_DB_SECRET_NAME']
    
    try:
        get_secret_value_response = client.get_secret_value(SecretId=rds_secret_name)
    except ClientError as e:
        raise e

    return json.loads(get_secret_value_response['SecretString'])