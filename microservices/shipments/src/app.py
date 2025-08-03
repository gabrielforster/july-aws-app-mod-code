import os
import time
import threading

from flask import (
    Flask, jsonify, make_response, request, abort
)

from flask_cors import CORS

import requests
import os
import logging

from subscriber import receive_payment_processed
from database import find_shipment_by_id, find_shipments

app = Flask(__name__)
CORS(app)

class HealthCheckFilter(logging.Filter):
    def filter(self, record):  
        return "shipments/health" not in record.getMessage()

log = logging.getLogger('werkzeug')
log.addFilter(HealthCheckFilter())

@app.route('/shipments/health', methods=['GET'])
def get_health_api():
    '''
    This function returns the service's status . 
    The method allowed is GET.

    Path:
    /shipments/health

    Returns:
    {
        "status": 'up'
    }
    '''
    return make_response(jsonify(
    {
        'status': 'up'
    }
    ), 200)

@app.route('/shipments', methods=['GET'])
def get_shipments_api():    
    result = find_shipments()
    return make_response(result, 200)    

@app.route('/shipments/<id>', methods=['GET'])
def find_shipment_api(id):
    '''
    This function returns a shipment based on a given id. 
    The method allowed is GET.

    Path:
    /shipments/<id>

    Returns:
    {
        "shipmentId": "a012920d-ab9f-4943-982b-20ede39c40b0",
        "paymentId": "cbadc19f-acfa-4f00-8ada-9fba69e52b3f",
        "orderId": "246dbf18-4a78-4d72-8599-5fbe9863a977",
        "status": "SHIPPED",
        "total": "340.00"
    }
    '''
    result = find_shipment_by_id(request.view_args['id'])
    return make_response(result, 200)

@app.errorhandler(404)
def not_found(error):
    '''
    This function returns a message as json.

    Parameters:
    error (err): Error message

    Returns:
    {
        'error': 'Not found'
    }
    '''
    return make_response(jsonify({'error': 'Not found'}), 404)


@app.errorhandler(405)
def not_allowed(error):
    '''
    This function returns a message as json.

    Parameters:
    error (err): Error message

    Returns:
    {
        'error': 'Not found'
    }
    '''
    return make_response(jsonify({'error': 'Method Not Allowed'}), 405)

def runFlask():
    app.run(host='0.0.0.0', port=6000)

def runWorker():
    while (1):
        receive_payment_processed()
        time.sleep(2)

if __name__ == '__main__':
    t1 = threading.Thread(target=runFlask)
    t2 = threading.Thread(target=runWorker)
    t1.start()
    t2.start()  
    