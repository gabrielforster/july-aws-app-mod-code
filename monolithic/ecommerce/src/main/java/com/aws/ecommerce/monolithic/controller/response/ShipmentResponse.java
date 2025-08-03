package com.aws.ecommerce.monolithic.controller.response;

import java.math.BigDecimal;
import java.util.UUID;

import com.aws.ecommerce.monolithic.bean.Shipment;

public class ShipmentResponse {

  private UUID id;

  private UUID paymentId;

  private UUID orderId;

  private UUID customerId;

  private String status;

  private BigDecimal total;
  
  public ShipmentResponse(Shipment shipment) {
    this.id = shipment.getId();
    this.orderId = shipment.getOrderId();
    this.paymentId = shipment.getPaymentId();
    this.customerId = shipment.getCustomerId();
    this.status = shipment.getStatus().name();
    this.total = shipment.getTotal();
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

  public UUID getPaymentId() {
    return paymentId;
  }

  public void setPaymentId(UUID paymentId) {
    this.paymentId = paymentId;
  } 

}
