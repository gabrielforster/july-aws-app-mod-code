package com.aws.ecommerce.payments.application.rest.response;

import java.math.BigDecimal;
import java.util.UUID;

import com.aws.ecommerce.payments.domain.Payment;

public class PaymentResponse {

  private UUID id;

  private UUID orderId;

  private UUID customerId;

  private String status;

  private BigDecimal total;
  
  public PaymentResponse(Payment payment) {
    this.id = payment.getId();
    this.orderId = payment.getOrderId();
    this.customerId = payment.getCustomerId();
    this.status = payment.getStatus().name();
    this.total = payment.getTotal();
  }

  public UUID getId() {
    return id;
  }

  public void setId(UUID id) {
    this.id = id;
  }

  public UUID getOrderId() {
    return orderId;
  }

  public void setOrderId(UUID orderId) {
    this.orderId = orderId;
  }

  public String getStatus() {
    return status;
  }

  public void setStatus(String status) {
    this.status = status;
  }

  public BigDecimal getTotal() {
    return total;
  }

  public void setTotal(BigDecimal total) {
    this.total = total;
  }

  public UUID getCustomerId() {
    return customerId;
  }

  public void setCustomerId(UUID customerId) {
    this.customerId = customerId;
  } 

}
