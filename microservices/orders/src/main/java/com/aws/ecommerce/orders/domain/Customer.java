package com.aws.ecommerce.orders.domain;

import java.util.Objects;
import java.util.UUID;

import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonProperty;

public class Customer {

  private UUID id;  

  @JsonCreator
  public Customer(@JsonProperty("id") final UUID id) {
    this.id = id;
  }

  public Customer() {
  }

  public UUID getId() {
    return id;
  }

  public void setId(UUID id) {
    this.id = id;
  }

  @Override
  public int hashCode() {
    return Objects.hash(id);
  }

  @Override
  public boolean equals(Object o) {
    if (this == o) return true;
      if (o == null || getClass() != o.getClass()) return false;
      Customer customer = (Customer) o;
      return Objects.equals(id, customer.id);
  }  

  @Override
  public String toString() {
    return "Customer [id=" + id + "]";
  }

}
