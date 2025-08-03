package com.aws.ecommerce.monolithic.dao;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Repository;

import com.aws.ecommerce.monolithic.bean.Customer;
import com.aws.ecommerce.monolithic.bean.Order;
import com.aws.ecommerce.monolithic.bean.OrderItem;
import com.aws.ecommerce.monolithic.bean.OrderStatus;
import com.aws.ecommerce.monolithic.bean.Payment;
import com.aws.ecommerce.monolithic.bean.PaymentStatus;
import com.aws.ecommerce.monolithic.bean.Product;
import com.aws.ecommerce.monolithic.bean.Shipment;
import com.aws.ecommerce.monolithic.bean.ShipmentStatus;

import java.util.ArrayList;

@Repository
public class EcommerceDaoImpl implements EcommerceDao {

  Logger logger = LoggerFactory.getLogger(EcommerceDaoImpl.class);
  
  private Connection connection;
  
  public EcommerceDaoImpl(@Value("${sm.creds.name:local}") String smCredsName) {
    try {
      this.connection = ConnectionFactory.getConnection(smCredsName);
    } catch(SQLException e) {
      e.printStackTrace();
			logger.info("ERROR: " + e.getMessage());
		}   
  }

  // @Override
  // public void createCustomer(final Customer customer) {
  //   try (
  //     PreparedStatement ps = this.connection.prepareStatement(SqlQueryEnum.CUSTOMER_INSERT.getQuery());
  //   ) {
  //     ps.setString(1, customer.getId().toString());
  //     ps.setString(2, customer.getName());
  //     ps.setString(3, customer.getEmail());
  //     ps.setString(4, customer.getCountry());  
  //     ps.execute();

  //     logger.info("Customer with ID " + customer.getId() + " was saved to Aurora");
  //   } catch(SQLException e) {
  //     e.printStackTrace();
	// 		logger.info("ERROR: " + e.getMessage());
	// 	}     
  // }

  // public Optional<Customer> findCustomerById(UUID customerId) {
  //   logger.info("Searching for customer with ID " + customerId.toString());
  //   Customer customer = new Customer();
  //   try (
  //     PreparedStatement ps = this.connection.prepareStatement(SqlQueryEnum.CUSTOMER_FIND_BY_ID.getQuery());
  //   ) {
  //     ps.setString(1, customerId.toString()); 
  //     try (ResultSet rs = ps.executeQuery()) {			
  //       if(!rs.next()) {
  //         logger.info("Customer with ID " + customerId.toString() + " not found");
  //       } else {
  //         do {
  //           customer = this.populateCustomerFromDatabase(rs);
  //         } while (rs.next());
  //       }			
  //     } 
  //   } catch(SQLException e) {
  //     e.printStackTrace();
  //     logger.info("ERROR: " + e.getMessage());
  //   }   
  //   logger.info("Customer with ID " + customerId.toString() + " retrieved from Aurora");
  //   return Optional.of(customer);
  // }

  // @Override
  // public List<Customer> getAllCustomers() {
  //   logger.info("Finding all customers in Aurora...");
  //   List<Customer> customers = new ArrayList<>();
  //   try (
  //     PreparedStatement ps = this.connection.prepareStatement(SqlQueryEnum.CUSTOMER_FIND_ALL.getQuery());
  //   ) {
  //     try (ResultSet rs = ps.executeQuery()) {			
  //       if(!rs.next()) {
  //         logger.info("No customers found");
  //       } else {
  //         do {
  //           customers.add(this.populateCustomerFromDatabase(rs));
  //         } while (rs.next());
  //       }			
  //     } 
  //   } catch(SQLException e) {
  //     e.printStackTrace();
  //     logger.info("ERROR: " + e.getMessage());
  //   }       
  //   return customers;
  // }

  // private Customer populateCustomerFromDatabase(final ResultSet rs) {    
  //   Customer customer = new Customer(); 
  //   try {
  //     customer.setId(UUID.fromString(rs.getString("customer_id")));
  //     customer.setName(rs.getString("name"));
  //     customer.setEmail(rs.getString("email"));
  //     customer.setCountry(rs.getString("country"));
  //   } catch(SQLException e) {
  //     e.printStackTrace();
  //     logger.info("ERROR: " + e.getMessage());
  //   }  
  //   return customer;
  // }

  @Override
  public List<Product> getAllProducts() {
    logger.info("Finding all products in Aurora...");
    List<Product> products = new ArrayList<>();
    try (
      PreparedStatement ps = this.connection.prepareStatement(SqlQueryEnum.PRODUCTS_FIND_ALL.getQuery());
    ) {
      try (ResultSet rs = ps.executeQuery()) {			
        if(!rs.next()) {
          logger.info("No products found");
        } else {
          do {
            products.add(this.populateProductFromDatabase(rs));
          } while (rs.next());
        }			
      } 
    } catch(SQLException e) {
      e.printStackTrace();
      logger.info("ERROR: " + e.getMessage());
    }       
    return products;
  }

  private Product populateProductFromDatabase(final ResultSet rs) {
    Product product = null;        
    try {
      product = new Product(
        UUID.fromString(rs.getString("product_id")), 
        new BigDecimal(rs.getDouble("price")), 
        rs.getString("name"),
        rs.getString("description"));
    } catch(SQLException e) {
      e.printStackTrace();
      logger.info("ERROR: " + e.getMessage());
    }  
    return product;
  }

  @Override
  public void saveOrder(Order order) {
    logger.info("Saving a new order to Aurora");
    this.createOrder(order);

    for (OrderItem orderItem : order.getOrderItems()) {
      this.createOrderItem(order, orderItem);
    }
  }

  private void createOrder (final Order order) {
    try (
      PreparedStatement ps = this.connection.prepareStatement(SqlQueryEnum.ORDERS_INSERT.getQuery());
    ) {
      ps.setString(1, order.getId().toString());
      ps.setString(2, order.getStatus().toString());
      ps.setDouble(3, order.getPrice().doubleValue());
      ps.setString(4, order.getCustomer().getId().toString());  
      ps.execute();

      logger.info("Order with ID " + order.getId() + " was saved to Aurora");
    } catch(SQLException e) {
      e.printStackTrace();
			logger.info("ERROR: " + e.getMessage());
		}     
  }

  private void createOrderItem (final Order order, final OrderItem orderItem) {
    try (
      PreparedStatement ps = this.connection.prepareStatement(SqlQueryEnum.ORDER_ITEMS_INSERT.getQuery());
    ) {
      ps.setString(1, order.getId().toString());
      ps.setString(2, orderItem.getProductId().toString());
      ps.setDouble(3, orderItem.getPrice().doubleValue());
      ps.execute();
    } catch(SQLException e) {
      e.printStackTrace();
			logger.info("ERROR: " + e.getMessage());
		}     
  }

  @Override
  public Optional<Order> findOrderById(final UUID id){
    Order order = null;;
    try (
      PreparedStatement ps = this.connection.prepareStatement(SqlQueryEnum.ORDER_FIND_BY_ID.getQuery());
    ) {
      ps.setString(1, id.toString()); 
      try (ResultSet rs = ps.executeQuery()) {			
        if(!rs.next()) {
          logger.info("Order with ID " + id.toString() + " not found");
        } else {
          do {
            order = this.populateOrderFromDatabase(order, rs);
          } while (rs.next());
        }			
      } 
    } catch(SQLException e) {
      e.printStackTrace();
      logger.info("ERROR: " + e.getMessage());
    }   
    logger.info("Order with ID " + id + " retrieved from Aurora");
    return Optional.of(order);
  }

  private Order populateOrderFromDatabase(Order order, ResultSet rs) {        
    try {
      if (order == null) {
        order = new Order();
        order.setId(UUID.fromString(rs.getString("order_id")));
        order.setStatus(rs.getString("order_status").equals(OrderStatus.CREATED.toString()) ? OrderStatus.CREATED : OrderStatus.COMPLETED);
        order.setPrice(BigDecimal.valueOf(0));

        Customer customer = new Customer();
        customer.setId(UUID.fromString(rs.getString("customer_id")));
        order.setCustomer(customer);
      }

      Product product = new Product(
        UUID.fromString(rs.getString("product_id")), 
        new BigDecimal(rs.getDouble("product_price")), 
        rs.getString("product_name"));

      order.addItem(product);

    } catch(SQLException e) {
      e.printStackTrace();
      logger.info("ERROR: " + e.getMessage());
    }  
    return order;
  }

  @Override
  public void saveOrderItemToOrder(Order order, OrderItem orderItem) {
    this.createOrderItem(order, orderItem);
    this.updateOrderPrice(order);
  }

  private void updateOrderPrice(Order order) {
    try (
      PreparedStatement ps = this.connection.prepareStatement(SqlQueryEnum.ORDER_UPDATE_PRICE.getQuery());
    ) {
      ps.setDouble(1, order.getPrice().doubleValue());
      ps.setString(2, order.getId().toString());
      ps.execute();

      logger.info("Order with ID " + order.getId() + " updated with new price of $" + order.getPrice().doubleValue());
    } catch(SQLException e) {
      e.printStackTrace();
			logger.info("ERROR: " + e.getMessage());
		}
  }

  @Override
  public void completeOrder(Order order) {
    try (
      PreparedStatement ps = this.connection.prepareStatement(SqlQueryEnum.ORDER_UPDATE_STATUS.getQuery());
    ) {
      ps.setString(1, order.getStatus().toString());
      ps.setString(2, order.getId().toString());
      ps.execute();

      logger.info("Order with ID " + order.getId() + " updated with new status of " + order.getStatus().toString());
    } catch(SQLException e) {
      e.printStackTrace();
			logger.info("ERROR: " + e.getMessage());
		}
  }

  // @Override
  // public void savePayment(Payment payment) {
  //   try (
  //     PreparedStatement ps = this.connection.prepareStatement(SqlQueryEnum.PAYMENT_INSERT.getQuery());
  //   ) {
  //     ps.setString(1, payment.getId().toString());
  //     ps.setString(2, payment.getOrderId().toString());
  //     ps.setString(3, payment.getCustomerId().toString());
  //     ps.setString(4, payment.getStatus().toString());  
  //     ps.setDouble(5, payment.getTotal().doubleValue());
  //     ps.execute();

  //     logger.info("Payment with ID " + payment.getId() + " was saved to Aurora");
  //   } catch(SQLException e) {
  //     e.printStackTrace();
	// 		logger.info("ERROR: " + e.getMessage());
	// 	}     
  // }

  // @Override
  // public Optional<Payment> findPaymentById(UUID paymentId) {
  //   logger.info("Searching for payment with ID " + paymentId.toString());
  //   Payment payment = new Payment();   
  //   try (
  //     PreparedStatement ps = this.connection.prepareStatement(SqlQueryEnum.PAYMENT_FIND_BY_ID.getQuery());
  //   ) {
  //     ps.setString(1, paymentId.toString()); 
  //     try (ResultSet rs = ps.executeQuery()) {			
  //       if(!rs.next()) {
  //         logger.info("Payment with ID " + paymentId.toString() + " not found");
  //       } else {
  //         do {
  //           payment = this.populatePaymentFromDatabase(rs);
  //         } while (rs.next());
  //       }			
  //     } 
  //   } catch(SQLException e) {
  //     e.printStackTrace();
  //     logger.info("ERROR: " + e.getMessage());
  //   }   
  //   logger.info("Payment with ID " + paymentId.toString() + " retrieved from Aurora");
  //   return Optional.of(payment);
  // }

  // @Override
  // public List<Payment> getAllPayments() {
  //   logger.info("Finding all payments in Aurora...");
  //   List<Payment> payments = new ArrayList<>();
  //   try (
  //     PreparedStatement ps = this.connection.prepareStatement(SqlQueryEnum.PAYMENTS_FIND_ALL.getQuery());
  //   ) {
  //     try (ResultSet rs = ps.executeQuery()) {			
  //       if(!rs.next()) {
  //         logger.info("No payments found");
  //       } else {
  //         do {
  //           payments.add(this.populatePaymentFromDatabase(rs));
  //         } while (rs.next());
  //       }			
  //     } 
  //   } catch(SQLException e) {
  //     e.printStackTrace();
  //     logger.info("ERROR: " + e.getMessage());
  //   }       
  //   return payments;
  // }

  // private Payment populatePaymentFromDatabase(final ResultSet rs) {    
  //   Payment payment = new Payment();
  //   try {
  //     payment.setId(UUID.fromString(rs.getString("payment_id")));
  //     payment.setOrderId(UUID.fromString(rs.getString("order_id")));
  //     payment.setCustomerId(UUID.fromString(rs.getString("customer_id")));
  //     payment.setStatus(this.getPaymentStatus(rs.getString("status")));
  //     payment.setTotal(new BigDecimal(rs.getDouble("total")));  
  //   } catch(SQLException e) {
  //     e.printStackTrace();
  //     logger.info("ERROR: " + e.getMessage());
  //   }  
  //   return payment;
  // }

  // private PaymentStatus getPaymentStatus(final String status) {
  //   return status.equals(PaymentStatus.CREATED.toString()) ? PaymentStatus.CREATED : PaymentStatus.PROCESSED;
  // }

  // public void saveShipment(Shipment shipment){
  //   try (
  //     PreparedStatement ps = this.connection.prepareStatement(SqlQueryEnum.SHIPMENT_INSERT.getQuery());
  //   ) {
  //     ps.setString(1, shipment.getId().toString());
  //     ps.setString(2, shipment.getPaymentId().toString());
  //     ps.setString(3, shipment.getOrderId().toString());
  //     ps.setString(4, shipment.getCustomerId().toString());
  //     ps.setString(5, shipment.getStatus().toString());  
  //     ps.setDouble(6, shipment.getTotal().doubleValue());
  //     ps.execute();

  //     logger.info("Shipment with ID " + shipment.getId() + " was saved to Aurora");
  //   } catch(SQLException e) {
  //     e.printStackTrace();
	// 		logger.info("ERROR: " + e.getMessage());
	// 	}     
  // }

  // public Optional<Shipment> findShipmentById(UUID shipmentId) {
  //   logger.info("Searching for shipment with ID " + shipmentId.toString());
  //   Shipment shipment = new Shipment();   
  //   try (
  //     PreparedStatement ps = this.connection.prepareStatement(SqlQueryEnum.SHIPMENT_FIND_BY_ID.getQuery());
  //   ) {
  //     ps.setString(1, shipmentId.toString()); 
  //     try (ResultSet rs = ps.executeQuery()) {			
  //       if(!rs.next()) {
  //         logger.info("Shipment with ID " + shipmentId.toString() + " not found");
  //       } else {
  //         do {
  //           shipment = this.populateShipmentFromDatabase(rs);
  //         } while (rs.next());
  //       }			
  //     } 
  //   } catch(SQLException e) {
  //     e.printStackTrace();
  //     logger.info("ERROR: " + e.getMessage());
  //   }   
  //   logger.info("Shipment with ID " + shipmentId.toString() + " retrieved from Aurora");
  //   return Optional.of(shipment);
  // }

  // @Override  
  // public List<Shipment> getAllShipments() {
  //   logger.info("Finding all shipments in Aurora...");
  //   List<Shipment> shipments = new ArrayList<>();
  //   try (
  //     PreparedStatement ps = this.connection.prepareStatement(SqlQueryEnum.SHIPMENTS_FIND_ALL.getQuery());
  //   ) {
  //     try (ResultSet rs = ps.executeQuery()) {			
  //       if(!rs.next()) {
  //         logger.info("No shipments found");
  //       } else {
  //         do {
  //           shipments.add(this.populateShipmentFromDatabase(rs));
  //         } while (rs.next());
  //       }			
  //     } 
  //   } catch(SQLException e) {
  //     e.printStackTrace();
  //     logger.info("ERROR: " + e.getMessage());
  //   }       
  //   return shipments;
  // }

  // private Shipment populateShipmentFromDatabase(final ResultSet rs) {    
  //   Shipment shipment = new Shipment();
  //   try {
  //     shipment.setId(UUID.fromString(rs.getString("shipment_id")));
  //     shipment.setPaymentId(UUID.fromString(rs.getString("payment_id")));
  //     shipment.setOrderId(UUID.fromString(rs.getString("order_id")));
  //     shipment.setCustomerId(UUID.fromString(rs.getString("customer_id")));
  //     shipment.setStatus(this.getShipmentStatus(rs.getString("status")));
  //     shipment.setTotal(new BigDecimal(rs.getDouble("total")));  
  //   } catch(SQLException e) {
  //     e.printStackTrace();
  //     logger.info("ERROR: " + e.getMessage());
  //   }  
  //   return shipment;
  // }

  // private ShipmentStatus getShipmentStatus(final String status) {
  //   return status.equals(ShipmentStatus.CREATED.toString()) ? ShipmentStatus.CREATED : ShipmentStatus.SHIPPED;
  // }
}
