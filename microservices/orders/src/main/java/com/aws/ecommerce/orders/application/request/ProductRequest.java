package com.aws.ecommerce.orders.application.request;

import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.aws.ecommerce.orders.domain.Product;

public class ProductRequest {

  private Product product;  

  @JsonCreator
  public ProductRequest(@JsonProperty("product") final Product product) {
    this.product = product;
  }

  public Product getProduct() {
    return product;
  }  
  
}
