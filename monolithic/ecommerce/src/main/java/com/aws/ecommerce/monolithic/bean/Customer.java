package com.aws.ecommerce.monolithic.bean;

import java.util.Objects;
import java.util.UUID;

import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonProperty;

public class Customer {

  private UUID id;

  private String name;

  private String email;

  private String country;

  public Customer(String name, String email, String country) {
    this.name = name;
    this.email = email;
    this.country = country;
  }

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
      if (!(obj instanceof Customer))
          return false;
      Customer other = (Customer) obj;
      return Objects.equals(id, other.id) && Objects.equals(name, other.name) && Objects.equals(email, other.email) && country == other.country;
  }

  @Override
  public String toString() {
    return "Customer [id=" + id + ", name=" + name + ", email=" + email + ", country=" + country + "]";
  }  

}
