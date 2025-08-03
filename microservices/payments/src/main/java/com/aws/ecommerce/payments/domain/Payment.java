package com.aws.ecommerce.payments.domain;

import java.math.BigDecimal;
import java.util.Objects;
import java.util.UUID;

import com.aws.ecommerce.payments.domain.exception.PaymentException;

public class Payment {
  
  private UUID id;

  private UUID orderId;

  private UUID customerId;

  private PaymentStatus status;

  private BigDecimal total;

  public Payment(UUID paymentId, UUID orderId, UUID customerId, BigDecimal total) {
    this.validateOrder(orderId);
    this.validateCustomer(customerId);

    this.id = paymentId;
    this.orderId = orderId;
    this.customerId = customerId;
    this.total = total;
    this.status = PaymentStatus.CREATED;
  }

  public Payment() {    
  }

  public void processPayment() {
    this.validateIfPaymentIsProcessed();
    this.status = PaymentStatus.PROCESSED;
  }

  private void validateIfPaymentIsProcessed() {
    if (PaymentStatus.PROCESSED.equals(status)) {
      throw new PaymentException("The payment was already processed. It cannot be reprocessed");
    }
  }

  private void validateOrder(final UUID orderId) {
    //WIP: call order service to validate if the order exists

    if (orderId == null) {
      throw new PaymentException("There must exist a valid order to create a new payment");
    }
  }

  private void validateCustomer(final UUID customerId) {
    //WIP: call customer service to validate if the order exists

    if (customerId == null) {
      throw new PaymentException("There must exist a valid customer to create a new payment");
    }
  }

  public UUID getId() {
    return id;
  }

  public PaymentStatus getStatus() {
    return status;
  }  

  public UUID getOrderId() {
    return orderId;
  }

  public BigDecimal getTotal() {
    return total;
  }  

  public UUID getCustomerId() {
    return customerId;
  } 

  public void setId(UUID id) {
    this.id = id;
  }

  public void setOrderId(UUID orderId) {
    this.orderId = orderId;
  }

  public void setStatus(PaymentStatus status) {
    this.status = status;
  }

  public void setTotal(BigDecimal total) {
    this.total = total;
  }

  public void setCustomerId(UUID customerId) {
    this.customerId = customerId;
  }

  @Override
  public int hashCode() {
    return Objects.hash(id, orderId, total, status, customerId);
  }

  @Override
  public boolean equals(Object obj) {
    if (this == obj)
      return true;
    if (!(obj instanceof Payment))
      return false;
    Payment other = (Payment) obj;
    return Objects.equals(id, other.id) && Objects.equals(orderId, other.orderId) && Objects.equals(customerId, other.customerId) && Objects.equals(total, other.total) && status == other.status;
  }

  @Override
  public String toString() {
    return "Payment [id=" + id + ", orderId=" + orderId + ", customerId=" + customerId + ", status=" + status + ", total=" + total + "]";
  }

}
