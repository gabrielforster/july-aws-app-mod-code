package com.aws.ecommerce.monolithic.controller.request;

import com.aws.ecommerce.monolithic.bean.Customer;
import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonProperty;

public class CustomerRequest {

  private Customer customer;

  @JsonCreator
  public CustomerRequest(@JsonProperty("name") String name, 
                        @JsonProperty("email") final String email,
                        @JsonProperty("country") final String country) {
    Customer customer = new Customer(name, email, country);                          
    this.customer = customer;
  }

  public Customer getCustomer() {
    return customer;
  }
}
