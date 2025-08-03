package com.aws.ecommerce.monolithic.dao;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import com.aws.ecommerce.monolithic.bean.Customer;
import com.aws.ecommerce.monolithic.bean.Order;
import com.aws.ecommerce.monolithic.bean.OrderItem;
import com.aws.ecommerce.monolithic.bean.Payment;
import com.aws.ecommerce.monolithic.bean.Product;
import com.aws.ecommerce.monolithic.bean.Shipment;

public interface EcommerceDao {

  // void createCustomer(final Customer customer);

  // List<Customer> getAllCustomers();

  // Optional<Customer> findCustomerById(UUID customerId);

  List<Product> getAllProducts();

  Optional<Order> findOrderById(UUID id);

  void saveOrder(Order order);

  void saveOrderItemToOrder(Order order, OrderItem orderItem);

  void completeOrder(Order order);

  // void savePayment(Payment payment);

  // Optional<Payment> findPaymentById(UUID paymentId);

  // List<Payment> getAllPayments();

  // void saveShipment(Shipment shipment);

  // Optional<Shipment> findShipmentById(UUID shipmentId);

  // List<Shipment> getAllShipments();
}
