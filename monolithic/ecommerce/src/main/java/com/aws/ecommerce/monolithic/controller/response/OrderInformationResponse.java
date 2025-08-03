package com.aws.ecommerce.monolithic.controller.response;

import java.math.BigDecimal;
import java.util.UUID;

import com.aws.ecommerce.monolithic.bean.OrderInformation;

public class OrderInformationResponse {

  private UUID customerId;

  private UUID orderId;

  private String orderStatus;

  private UUID paymentId;

  private String paymentStatus;

  private UUID shipmentId;

  private String shipmentStatus;

  private BigDecimal total;

  public OrderInformationResponse (OrderInformation orderInformation) {
    this.customerId = orderInformation.getCustomerId();
    this.orderId = orderInformation.getOrderId();
    this.orderStatus = orderInformation.getOrderStatus();
    this.paymentId = orderInformation.getPaymentId();
    this.paymentStatus = orderInformation.getPaymentStatus();
    this.shipmentId = orderInformation.getShipmentId();
    this.shipmentStatus = orderInformation.getShipmentStatus();
    this.total = orderInformation.getTotal();
  }

  public UUID getCustomerId() {
    return customerId;
  }

  public void setCustomerId(UUID customerId) {
    this.customerId = customerId;
  }

  public UUID getOrderId() {
    return orderId;
  }

  public void setOrderId(UUID orderId) {
    this.orderId = orderId;
  }

  public String getOrderStatus() {
    return orderStatus;
  }

  public void setOrderStatus(String orderStatus) {
    this.orderStatus = orderStatus;
  }

  public UUID getPaymentId() {
    return paymentId;
  }

  public void setPaymentId(UUID paymentId) {
    this.paymentId = paymentId;
  }

  public String getPaymentStatus() {
    return paymentStatus;
  }

  public void setPaymentStatus(String paymentStatus) {
    this.paymentStatus = paymentStatus;
  }

  public UUID getShipmentId() {
    return shipmentId;
  }

  public void setShipmentId(UUID shipmentId) {
    this.shipmentId = shipmentId;
  }

  public String getShipmentStatus() {
    return shipmentStatus;
  }

  public void setShipmentStatus(String shipmentStatus) {
    this.shipmentStatus = shipmentStatus;
  }

  public BigDecimal getTotal() {
    return total;
  }

  public void setTotal(BigDecimal total) {
    this.total = total;
  }

  

}
