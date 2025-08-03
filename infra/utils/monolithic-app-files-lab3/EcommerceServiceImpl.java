package com.aws.ecommerce.monolithic.service;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.aws.ecommerce.monolithic.bean.Customer;
import com.aws.ecommerce.monolithic.bean.Order;
import com.aws.ecommerce.monolithic.bean.OrderInformation;
import com.aws.ecommerce.monolithic.bean.OrderItem;
import com.aws.ecommerce.monolithic.bean.OrderStatus;
import com.aws.ecommerce.monolithic.bean.Payment;
import com.aws.ecommerce.monolithic.bean.PaymentStatus;
import com.aws.ecommerce.monolithic.bean.Product;
import com.aws.ecommerce.monolithic.bean.Shipment;
import com.aws.ecommerce.monolithic.bean.ShipmentStatus;
import com.aws.ecommerce.monolithic.dao.EcommerceDao;

@Service
public class EcommerceServiceImpl implements EcommerceService {
  
  Logger logger = LoggerFactory.getLogger(EcommerceServiceImpl.class);

  @Autowired
  private EcommerceDao ecommerceDao;  

  @Autowired
  private CustomersACL customersACL;

  @Autowired
  private EventBridgeOrderEventBus eventRouter;

  // @Override
  // public Customer createCustomer(Customer customer) {
  //   customer.setId(UUID.randomUUID());
  //   this.ecommerceDao.createCustomer(customer);
  //   return customer;
  // }

  // @Override
  // public List<Customer> getAllCustomers() {
  //   return this.ecommerceDao.getAllCustomers();
  // }

  @Override
  public List<Product> getAllProducts() {
    return this.ecommerceDao.getAllProducts();
  }

  @Override
  public UUID createOrder(final Customer customer, final Product product) {
    // Getting customer info from within the monolithic app, creating a coupling dependency
    //final Customer existingCustomer = this.ecommerceDao.findCustomerById(customer.getId()).get();

    // Getting the customer from the microservice. This is the anti-corruption layer to no break the funcionality 
    // until Orders is migrated to its own microservice and redefine the logic
    final Customer existingCustomer = this.customersACL.getCustomerFromMicroservice(customer.getId());

    final Order order = new Order(UUID.randomUUID(), existingCustomer, product);
    this.ecommerceDao.saveOrder(order);
    return order.getId();
  }

  @Override
  public void addProduct(final UUID id, final Product product) {
    final Order order = getOrder(id);

    logger.info("Order returned -> " + order);
    logger.info("Customer returned -> " + order.getCustomer());

    order.addItem(product);    
    this.ecommerceDao.saveOrderItemToOrder(order, new OrderItem(product));
  }

  @Override
  public OrderInformation completeOrder(final UUID id) {
    OrderInformation orderInformation = null;
    final Order order = getOrder(id);
    order.complete();
    this.ecommerceDao.completeOrder(order);

    if (order.getStatus().equals(OrderStatus.COMPLETED)) {      
      //Payment payment = this.processPayment(order.getId(), order.getCustomer().getId(), order.getPrice());

      // Challenge 2 - Uncomment this line to add a new event when an order is completed to decouple using EDA.
      // Challenge 2 - This will trigger the payments microservice
      this.eventRouter.publish(order);

      // if (payment.getStatus().equals(PaymentStatus.PROCESSED)) {
      //   Shipment shipment = this.processShipment(payment.getId(), payment.getOrderId(), payment.getCustomerId(), payment.getTotal());
      //   if (shipment.getStatus().equals(ShipmentStatus.SHIPPED)) {
      //     logger.info("Order completed, Payments processed and Shipments shipped successfully");
      //     orderInformation = new OrderInformation(order, payment, shipment);
      //   }
      // }      
      orderInformation = new OrderInformation(order);
    }    
    return orderInformation;
  }

  // private Payment processPayment(final UUID orderId, final UUID customerId, final BigDecimal total) {
  //   Payment payment = new Payment(UUID.randomUUID(), orderId, customerId, total);
  //   payment.processPayment();
  //   this.ecommerceDao.savePayment(payment);
  //   return payment;
  // }

  // private Shipment processShipment(final UUID paymentId, final UUID orderId, final UUID customerId, final BigDecimal total) {
  //   Shipment shipment = new Shipment(UUID.randomUUID(), paymentId, orderId, customerId, total);
  //   shipment.processShipment();
  //   this.ecommerceDao.saveShipment(shipment);
  //   return shipment;
  // }

  // @Override
  // public Payment findPaymentById(final UUID paymentId) {
  //   return this.ecommerceDao.findPaymentById(paymentId)
  //   .orElseThrow(() -> new RuntimeException("Payment with given id does not exist"));
  // }

  // @Override
  // public List<Payment> getAllPayments() {
  //   return this.ecommerceDao.getAllPayments();
  // }

  // @Override
  // public Shipment findShipmentById(final UUID shipmentId) {
  //   return this.ecommerceDao.findShipmentById(shipmentId)
  //   .orElseThrow(() -> new RuntimeException("Shipment with given id does not exist"));
  // }

  // @Override
  // public List<Shipment> getAllShipments() {
  //   return this.ecommerceDao.getAllShipments();
  // }

  private Order getOrder(final UUID id) {
    Order order = this.ecommerceDao.findOrderById(id)
      .orElseThrow(() -> new RuntimeException("Order with given id does not exist"));

    // Getting customer info from within the monolithic app, creating a coupling dependency
    //final Customer existingCustomer = this.ecommerceDao.findCustomerById(order.getCustomer().getId()).get();

    // Getting the customer from the microservice. This is the anti-corruption layer to no break the funcionality 
    // until Orders is migrated to its own microservice and redefine the logic
    final Customer existingCustomer = this.customersACL.getCustomerFromMicroservice(order.getCustomer().getId());
    order.setCustomer(existingCustomer);
    return order;
  }
  
}
