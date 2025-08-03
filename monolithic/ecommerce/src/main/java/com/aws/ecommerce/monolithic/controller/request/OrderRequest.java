package com.aws.ecommerce.monolithic.controller.request;

import com.aws.ecommerce.monolithic.bean.Customer;
import com.aws.ecommerce.monolithic.bean.Product;
import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonProperty;

public class OrderRequest {

  private Customer customer;
  
  private Product product;

  @JsonCreator
  public OrderRequest(@JsonProperty("customer") final Customer customer, 
                      @JsonProperty("product") final Product product) {
    this.customer = customer;
    this.product = product;
  }

  public Customer getCustomer() {
    return customer;
  }

  public Product getProduct() {
    return product;
  } 
  
}
