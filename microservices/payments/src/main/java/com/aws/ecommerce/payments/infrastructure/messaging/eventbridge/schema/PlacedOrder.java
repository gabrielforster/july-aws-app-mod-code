package com.aws.ecommerce.payments.infrastructure.messaging.eventbridge.schema;

import java.util.Objects;
import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.Date;
import java.io.Serializable;

public class PlacedOrder implements Serializable {
  private static final long serialVersionUID = 1L;

  @JsonProperty("orderId")
  private String orderId = null;

  @JsonProperty("customerId")
  private String customerId = null;

  @JsonProperty("price")
  private Double price = null;

  @JsonProperty("createdAt")
  private Date createdAt = null;

  public PlacedOrder orderId(String orderId) {
    this.orderId = orderId;
    return this;
  }
  

  public String getOrderId() {
    return orderId;
  }

  public void setOrderId(String orderId) {
    this.orderId = orderId;
  }

  public PlacedOrder customerId(String customerId) {
    this.customerId = customerId;
    return this;
  }
  

  public String getCustomerId() {
    return customerId;
  }

  public void setCustomerId(String customerId) {
    this.customerId = customerId;
  }

  public PlacedOrder price(Double price) {
    this.price = price;
    return this;
  }
  

  public Double getPrice() {
    return price;
  }

  public void setPrice(Double price) {
    this.price = price;
  }

  public PlacedOrder createdAt(Date createdAt) {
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
    PlacedOrder placedOrder = (PlacedOrder) o;
    return Objects.equals(this.orderId, placedOrder.orderId) &&
        Objects.equals(this.customerId, placedOrder.customerId) &&
        Objects.equals(this.price, placedOrder.price) &&
        Objects.equals(this.createdAt, placedOrder.createdAt);
  }

  @Override
  public int hashCode() {
    return java.util.Objects.hash(orderId, customerId, price, createdAt);
  }


  @Override
  public String toString() {
    StringBuilder sb = new StringBuilder();
    sb.append("class PlacedOrder {\n");
    
    sb.append("    orderId: ").append(toIndentedString(orderId)).append("\n");
    sb.append("    customerId: ").append(toIndentedString(customerId)).append("\n");
    sb.append("    price: ").append(toIndentedString(price)).append("\n");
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
