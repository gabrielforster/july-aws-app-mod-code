package com.aws.ecommerce.monolithic.bean;

import java.math.BigDecimal;
import java.util.UUID;

public class OrderInformation {

  private UUID customerId;

  private UUID orderId;

  private String orderStatus;

  private UUID paymentId;

  private String paymentStatus;

  private UUID shipmentId;

  private String shipmentStatus;

  private BigDecimal total;

  public OrderInformation(Order order, Payment payment, Shipment shipment) {
    this.customerId = order.getCustomer().getId();
    this.orderId = order.getId();
    this.orderStatus = order.getStatus().toString();
    this.paymentId = payment.getId();
    this.paymentStatus = payment.getStatus().toString();
    this.shipmentId = shipment.getId();
    this.shipmentStatus = shipment.getStatus().toString();
    this.total = order.getPrice();
  }

  public OrderInformation(Order order) {
    this.customerId = order.getCustomer().getId();
    this.orderId = order.getId();
    this.orderStatus = order.getStatus().toString();
    this.total = order.getPrice();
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
