package com.aws.ecommerce.payments.infrastructure.repository;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

import com.aws.ecommerce.payments.domain.Payment;
import com.aws.ecommerce.payments.domain.PaymentStatus;
import com.aws.ecommerce.payments.domain.repository.PaymentRepository;
import com.aws.ecommerce.payments.infrastructure.repository.enums.SqlQueryEnum;
import com.aws.ecommerce.payments.infrastructure.repository.factory.ConnectionFactory;

@Component
public class AuroraPaymentRepository implements PaymentRepository {

  Logger logger = LoggerFactory.getLogger(AuroraPaymentRepository.class);

  private Connection connection;

  public AuroraPaymentRepository() {
    try {
      this.connection = ConnectionFactory.getConnection();
    } catch(SQLException e) {
      e.printStackTrace();
			logger.error("ERROR: " + e.getMessage());
		}   
  }
  
  @Override
  public void save(Payment payment) {
    try (
      PreparedStatement ps = this.connection.prepareStatement(SqlQueryEnum.PAYMENT_INSERT.getQuery());
    ) {
      ps.setString(1, payment.getId().toString());
      ps.setString(2, payment.getOrderId().toString());
      ps.setString(3, payment.getCustomerId().toString());
      ps.setString(4, payment.getStatus().toString());  
      ps.setDouble(5, payment.getTotal().doubleValue());
      ps.execute();

      logger.info("Payment with ID " + payment.getId() + " was saved to Aurora");
    } catch(SQLException e) {
      e.printStackTrace();
			logger.error("ERROR: " + e.getMessage());
		}     
  }

  @Override
  public Optional<Payment> findById(UUID uuid) {
    logger.info("Searching for payment with ID " + uuid.toString());
    Payment payment = new Payment();   
    try (
      PreparedStatement ps = this.connection.prepareStatement(SqlQueryEnum.PAYMENT_FIND_BY_ID.getQuery());
    ) {
      ps.setString(1, uuid.toString()); 
      try (ResultSet rs = ps.executeQuery()) {			
        if(!rs.next()) {
          logger.info("Payment with ID " + uuid.toString() + " not found");
        } else {
          do {
            payment = this.populatePaymentFromDatabase(rs);
          } while (rs.next());
        }			
      } 
    } catch(SQLException e) {
      e.printStackTrace();
      logger.error("ERROR: " + e.getMessage());
    }   
    logger.info("Payment with ID " + uuid.toString() + " retrieved from Aurora");
    return Optional.of(payment);
  }

  @Override
  public List<Payment> getAllPayments() {
    logger.info("Finding all payments in Aurora...");
    List<Payment> payments = new ArrayList<>();
    try (
      PreparedStatement ps = this.connection.prepareStatement(SqlQueryEnum.PAYMENTS_FIND_ALL.getQuery());
    ) {
      try (ResultSet rs = ps.executeQuery()) {			
        if(!rs.next()) {
          logger.info("No payments found");
        } else {
          do {
            payments.add(this.populatePaymentFromDatabase(rs));
          } while (rs.next());
        }			
      } 
    } catch(SQLException e) {
      e.printStackTrace();
      logger.error("ERROR: " + e.getMessage());
    }       
    return payments;
  }

  private Payment populatePaymentFromDatabase(final ResultSet rs) {    
    Payment payment = new Payment();
    try {
      payment.setId(UUID.fromString(rs.getString("payment_id")));
      payment.setOrderId(UUID.fromString(rs.getString("order_id")));
      payment.setCustomerId(UUID.fromString(rs.getString("customer_id")));
      payment.setStatus(this.getPaymentStatus(rs.getString("status")));
      payment.setTotal(new BigDecimal(rs.getDouble("total")));  
    } catch(SQLException e) {
      e.printStackTrace();
      logger.info("ERROR: " + e.getMessage());
    }  
    return payment;
  }

  private PaymentStatus getPaymentStatus(final String status) {
    return status.equals(PaymentStatus.CREATED.toString()) ? PaymentStatus.CREATED : PaymentStatus.PROCESSED;
  }
  
}
