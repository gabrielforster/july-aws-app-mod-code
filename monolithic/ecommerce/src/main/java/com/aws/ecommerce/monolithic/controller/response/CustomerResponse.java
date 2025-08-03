package com.aws.ecommerce.monolithic.controller.response;

import java.util.Objects;
import java.util.UUID;

import com.aws.ecommerce.monolithic.bean.Customer;

public class CustomerResponse {

  private UUID id;

  private String name;

  private String email;

  private String country;

  public CustomerResponse(Customer customer) {
    this.id = customer.getId();
    this.name = customer.getName();
    this.email = customer.getEmail();
    this.country = customer.getCountry();
  }

  public UUID getId() {
    return id;
  }

  public void setId(UUID id) {
    this.id = id;
  }

  public String getName() {
    return name;
  }

  public void setName(String name) {
    this.name = name;
  }

  public String getEmail() {
    return email;
  }

  public void setEmail(String email) {
    this.email = email;
  }

  public String getCountry() {
    return country;
  }

  public void setCountry(String country) {
    this.country = country;
  }

  @Override
  public int hashCode() {
    return Objects.hash(id, name, email, country);
  }

  @Override
  public boolean equals(Object obj) {
      if (this == obj)
          return true;
      if (!(obj instanceof CustomerResponse))
          return false;
          CustomerResponse other = (CustomerResponse) obj;
      return Objects.equals(id, other.id) && Objects.equals(name, other.name) && Objects.equals(email, other.email) && country == other.country;
  }

  @Override
  public String toString() {
    return "CustomerResponse [id=" + id + ", name=" + name + ", email=" + email + ", country=" + country + "]";
  }  

}
