package com.aws.ecommerce.monolithic.bean;

import java.math.BigDecimal;
import java.util.Objects;
import java.util.UUID;

import com.aws.ecommerce.monolithic.exception.ShipmentException;

public class Shipment {

  private UUID id;
  
  private UUID paymentId;
  
  private UUID orderId;
  
  private UUID customerId;
  
  private ShipmentStatus status;
  
  private BigDecimal total;

  public Shipment(UUID shipmentId, UUID paymentId, UUID orderId, UUID customerId, BigDecimal total) {
    this.validateOrder(orderId);
    this.validatePayment(paymentId);
    this.validateCustomer(customerId);

    this.id = shipmentId;
    this.paymentId = paymentId;
    this.orderId = orderId;
    this.customerId = customerId;
    this.total = total;
    this.status = ShipmentStatus.CREATED;
  }

  public Shipment() {
  }


  public void processShipment() {
    this.validateIfShipmentIsShipped();
    this.status = ShipmentStatus.SHIPPED;
  }

  private void validateIfShipmentIsShipped() {
    if (ShipmentStatus.SHIPPED.equals(status)) {
      throw new ShipmentException("The payment was already shipped. It cannot be reprocessed");
    }
  }

  private void validateOrder(final UUID orderId) {
    //WIP: call order service to validate if the order exists

    if (orderId == null) {
      throw new ShipmentException("There must exist a valid order to create a new shipment");
    }
  }

  private void validatePayment(final UUID paymentId) {
    //WIP: call payment service to validate if the order exists

    if (paymentId == null) {
      throw new ShipmentException("There must exist a valid payment to create a new shipment");
    }
  }

  private void validateCustomer(final UUID customerId) {
    //WIP: call customer service to validate if the order exists

    if (customerId == null) {
      throw new ShipmentException("There must exist a valid customer to create a new shipment");
    }
  }

  public UUID getId() {
    return id;
  }

  public void setId(UUID id) {
    this.id = id;
  }

  public UUID getPaymentId() {
    return paymentId;
  }

  public void setPaymentId(UUID paymentId) {
    this.paymentId = paymentId;
  }

  public UUID getOrderId() {
    return orderId;
  }

  public void setOrderId(UUID orderId) {
    this.orderId = orderId;
  }

  public UUID getCustomerId() {
    return customerId;
  }

  public void setCustomerId(UUID customerId) {
    this.customerId = customerId;
  }

  public ShipmentStatus getStatus() {
    return status;
  }

  public void setStatus(ShipmentStatus status) {
    this.status = status;
  }

  public BigDecimal getTotal() {
    return total;
  }

  public void setTotal(BigDecimal total) {
    this.total = total;
  }

  @Override
  public int hashCode() {
    return Objects.hash(id, paymentId, orderId, total, status, customerId);
  }

  @Override
  public boolean equals(Object obj) {
    if (this == obj)
      return true;
    if (!(obj instanceof Shipment))
      return false;
    Shipment other = (Shipment) obj;
    return Objects.equals(id, other.id) && Objects.equals(paymentId, other.paymentId) && Objects.equals(orderId, other.orderId) && Objects.equals(customerId, other.customerId) && Objects.equals(total, other.total) && status == other.status;
  }

  @Override
  public String toString() {
    return "Shipment [id=" + id + ", paymentId=" + paymentId + ", orderId=" + orderId + ", customerId=" + customerId + ", status=" + status + ", total=" + total + "]";
  }

}
