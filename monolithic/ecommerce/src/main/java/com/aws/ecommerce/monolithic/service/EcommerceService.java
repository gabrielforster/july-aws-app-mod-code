package com.aws.ecommerce.monolithic.service;

import java.util.List;
import java.util.UUID;

import com.aws.ecommerce.monolithic.bean.Customer;
import com.aws.ecommerce.monolithic.bean.OrderInformation;
import com.aws.ecommerce.monolithic.bean.Payment;
import com.aws.ecommerce.monolithic.bean.Product;
import com.aws.ecommerce.monolithic.bean.Shipment;

public interface EcommerceService {

  // Customer createCustomer(final Customer customer);

  // List<Customer> getAllCustomers();

  List<Product> getAllProducts();

  UUID createOrder(final Customer customer, final Product product);

  void addProduct(final UUID id, final Product product);

  OrderInformation completeOrder(final UUID id);

  // Payment findPaymentById(final UUID paymentId);

  // List<Payment> getAllPayments();

  // Shipment findShipmentById(final UUID shipmentId);

  // List<Shipment> getAllShipments();
}
