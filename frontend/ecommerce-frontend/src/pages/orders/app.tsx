/* eslint-disable @typescript-eslint/no-explicit-any */
import React, { useState, useEffect } from 'react';
import ContentLayout from '@cloudscape-design/components/content-layout';
import SpaceBetween from '@cloudscape-design/components/space-between';
import Header from '@cloudscape-design/components/header';
import HelpPanel from '@cloudscape-design/components/help-panel';
import FormField from '@cloudscape-design/components/form-field';
import Form from '@cloudscape-design/components/form';
import Button from '@cloudscape-design/components/button';
import Container from '@cloudscape-design/components/container';
import Select from "@cloudscape-design/components/select";

import Navigation from '../../components/navigation';
import Breadcrumbs from '../../components/breadcrumbs';
import Shell from '../../layouts/shell';

export default function App() {
  const ecommerceDns = import.meta.env.VITE_ECOMMERCE_DNS;
  const ecommerceProtocol = import.meta.env.VITE_ECOMMERCE_PROTOCOL;
  const isDevEnv = (import.meta.env.VITE_IS_DEV_ENV === 'true');

  const [customersData, setCustomersData] = useState([]);
  const [productsData, setProductsData] = useState([]);
  const [orderId, setOrderId] = useState([]);
  const [orderData, setOrderData] = useState([]);
  const [selectedCustomerOption, setSelectedCustomerOption] = React.useState({ label: "Choose a customer", value: "nil" });
  const [selectedProductOption, setSelectedProductOption] = React.useState({ label: "Choose a product", value: "nil" });

  useEffect(() => {    
    getCustomers();
    getProducts();
  }, []);

  const getCustomers = async () => {
    try {
      const response = await fetch(ecommerceProtocol + '://' + ecommerceDns + '/ecommerce/customers');
      const result = await response.json();
      setCustomersData(result.map(customer => (
        {
          value: customer.id,
          label: customer.name
        })
      )); 
    } catch (error) {
      console.error('Error fetching data:', error);
    }
  };

  const getProducts = async () => {
    try {
      const response = await fetch(ecommerceProtocol + '://' + ecommerceDns + '/ecommerce/products');
      const result = await response.json();
      setProductsData(result.map(customer => (
        {
          value: customer.id + "|" + customer.name  + "|" + customer.price,
          label: customer.name + " - " + customer.description + ": $" + customer.price
        })
      ));   
    } catch (error) {
      console.error('Error fetching data:', error);
    }
  };

  const createOrder = async (orderDataReq) => {
    try {      
      const response = await fetch(ecommerceProtocol + '://' + ecommerceDns + '/ecommerce/orders', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json'
        },
        body: JSON.stringify(orderDataReq)
      });
      const result = await response.json();
      setOrderId(result.id);
    } catch (error) {
      console.error('Error saving customer:', error);
    }
  };

  const completeOrder = async () => {
    try {      
      const payload = '';
      const response = await fetch(ecommerceProtocol + '://' + ecommerceDns + '/ecommerce/orders/' + orderId + '/complete', {
        method: 'POST',        
        body: JSON.stringify(payload)
      });
      const result = await response.json();
      setOrderData(result);
    } catch (error) {
      console.error('Error saving customer:', error);
    }
  };

  const saveOrder = async () => {
    const customer = {
      id: selectedCustomerOption.value
    }

    const product = await prepareProductToSave();

    const orderData = {
      customer: customer,
      product: product
    };

    await createOrder(orderData);    
    await cleanUpSelects(); 
  }

  const prepareProductToSave = async () => {
    const product = selectedProductOption.value.split("|");
    return {
      id: product[0],
      name: product[1],
      price: parseFloat(product[2])
    }    
  }

  const cleanUpSelects = async () => {
    setSelectedCustomerOption({ label: "Choose a customer", value: "nil" });
    setSelectedProductOption({ label: "Choose a product", value: "nil" });
  };

  const handleNewOrderSubmit = (e: any) => {
    e.preventDefault();
    saveOrder();
  };

  const handleCompleteSubmit = (e: any) => {
    e.preventDefault();
    completeOrder();
  }

  const handleCleanSubmit = (e:any) => {
    e.preventDefault();
    cleanUpSelects(); 
    setOrderId('')
    setOrderData([]);    
  }
  
  return (
    <Shell
      breadcrumbs={<Breadcrumbs active={{ text: 'Orders', href: (isDevEnv == true) ? '/orders/index.html' : '/orders' }} />}
      navigation={<Navigation />}
      tools={<HelpPanel header={<h2>Help panel</h2>} />}
    >
      <ContentLayout
        header={
          <Header 
            variant="h1" 
            description="This is a simulation for a flow to create an order for a given product. Only to call some backend APIs. This is not intended to work as a productive e-commerce application."
          >
            Orders
          </Header>
        }
      >
        <SpaceBetween size='m'>
          <form onSubmit={handleNewOrderSubmit}>
            <Form
              actions={
                <SpaceBetween direction="horizontal" size="xs">
                  <Button href="/home/index.html" variant="link">
                    Cancel
                  </Button>
                  <Button formAction="submit" variant="primary">
                    Create new order
                  </Button>
                </SpaceBetween>
              }
            >
              <Container header={<Header variant="h2">
                Step 1 - Choose a customer and a product to create a new order
              </Header>}>

              <SpaceBetween direction="vertical" size="l">
                <FormField
                  label="Customers"
                  i18nStrings={{
                    errorIconAriaLabel: 'Error',
                  }}
                >
                  <Select
                    placeholder="Select a customer"
                    selectedOption={selectedCustomerOption}
                    onChange={({ detail }) => setSelectedCustomerOption(detail.selectedOption)}
                    options={customersData}                    
                  />
                </FormField>
              
                <FormField
                  label="Products"
                  i18nStrings={{
                    errorIconAriaLabel: 'Error',
                  }}
                >
                  <Select
                    placeholder="Select a product"
                    selectedOption={selectedProductOption}
                    onChange={({ detail }) => setSelectedProductOption(detail.selectedOption)}
                    options={productsData}                    
                  />
                </FormField>
              </SpaceBetween>
              </Container>  
              </Form>
          </form>
        </SpaceBetween>
        <br/>    
        <SpaceBetween size='m'>
          <form onSubmit={handleCompleteSubmit}>
            <Form
              actions={
                <SpaceBetween direction="horizontal" size="xs">                  
                  <Button formAction="submit" variant="primary">
                    Place order
                  </Button>
                </SpaceBetween>
              }
            >
              <Container header={<Header variant="h2">
                Step 2 - Click on the button to place the order
              </Header>}>
                <p><b>Order ID:</b> {orderId}</p>     
              </Container>  
              </Form>
          </form>
        </SpaceBetween>      
        <br/>    
        <SpaceBetween size='m'>
          <form onSubmit={handleCleanSubmit}>
            <Form
              actions={
                <SpaceBetween direction="horizontal" size="xs">                  
                  <Button formAction="submit" variant="primary">
                    Start over
                  </Button>
                </SpaceBetween>
              }
            >
              <Container header={<Header variant="h2">
                Step 3 - Check order placed
              </Header>}>
              <p><b>Customer ID:</b> {orderData.customerId}</p>
              <p><b>Order: </b>{orderData.orderId} <b>- Status: </b>{orderData.orderStatus}</p>
              <p><b>Payment ID: </b>{orderData.paymentId} <b>- Status: </b>{orderData.paymentStatus}</p>
              <p><b>Shipment ID: </b>{orderData.shipmentId} <b>- Status: </b>{orderData.shipmentStatus}</p>
              <p><b>Total: $ </b>{orderData.total}</p>  
              </Container>  
            </Form>
          </form>
        </SpaceBetween>          

      </ContentLayout>

    </Shell>
  );
}
