package com.aws.ecommerce.payments.infrastructure.messaging.eventbridge.schema;

import java.util.Objects;
import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.Date;
import java.io.Serializable;

public class PaymentProcessed implements Serializable {
  private static final long serialVersionUID = 1L;

  @JsonProperty("paymentId")
  private String paymentId = null;

  @JsonProperty("orderId")
  private String orderId = null;

  @JsonProperty("customerId")
  private String customerId = null;

  @JsonProperty("total")
  private Double total = null;

  @JsonProperty("createdAt")
  private Date createdAt = null;

  public PaymentProcessed paymentId(String paymentId) {
    this.paymentId = paymentId;
    return this;
  }
  

  public String getPaymentId() {
    return paymentId;
  }

  public void setPaymentId(String paymentId) {
    this.paymentId = paymentId;
  }

  public PaymentProcessed orderId(String orderId) {
    this.orderId = orderId;
    return this;
  }
  

  public String getOrderId() {
    return orderId;
  }

  public void setOrderId(String orderId) {
    this.orderId = orderId;
  }

  public PaymentProcessed customerId(String customerId) {
    this.customerId = customerId;
    return this;
  }
  

  public String getCustomerId() {
    return customerId;
  }

  public void setCustomerId(String customerId) {
    this.customerId = customerId;
  }

  public PaymentProcessed total(Double total) {
    this.total = total;
    return this;
  }
  

  public Double getTotal() {
    return total;
  }

  public void setTotal(Double total) {
    this.total = total;
  }

  public PaymentProcessed createdAt(Date createdAt) {
    this.createdAt = createdAt;
    return this;
  }
  

  public Date getCreatedAt() {
    return createdAt;
  }

  public void setCreatedAt(Date createdAt) {
    this.createdAt = createdAt;
  }

  @Override
  public boolean equals(java.lang.Object o) {
    if (this == o) {
      return true;
    }
    if (o == null || getClass() != o.getClass()) {
      return false;
    }
    PaymentProcessed paymentProcessed = (PaymentProcessed) o;
    return Objects.equals(this.paymentId, paymentProcessed.paymentId) &&
        Objects.equals(this.orderId, paymentProcessed.orderId) &&
        Objects.equals(this.customerId, paymentProcessed.customerId) &&
        Objects.equals(this.total, paymentProcessed.total) &&
        Objects.equals(this.createdAt, paymentProcessed.createdAt);
  }

  @Override
  public int hashCode() {
    return java.util.Objects.hash(paymentId, orderId, customerId, total, createdAt);
  }


  @Override
  public String toString() {
    StringBuilder sb = new StringBuilder();
    sb.append("class PaymentProcessed {\n");
    
    sb.append("    paymentId: ").append(toIndentedString(paymentId)).append("\n");
    sb.append("    orderId: ").append(toIndentedString(orderId)).append("\n");
    sb.append("    customerId: ").append(toIndentedString(customerId)).append("\n");
    sb.append("    total: ").append(toIndentedString(total)).append("\n");
    sb.append("    createdAt: ").append(toIndentedString(createdAt)).append("\n");
    sb.append("}");
    return sb.toString();
  }

  private String toIndentedString(java.lang.Object o) {
    if (o == null) {
      return "null";
    }
    return o.toString().replace("\n", "\n    ");
  }

}
