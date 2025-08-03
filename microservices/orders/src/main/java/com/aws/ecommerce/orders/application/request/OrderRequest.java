package com.aws.ecommerce.orders.application.request;

import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.aws.ecommerce.orders.domain.Customer;
import com.aws.ecommerce.orders.domain.Product;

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
