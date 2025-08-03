package com.aws.ecommerce.monolithic.controller.request;

import com.aws.ecommerce.monolithic.bean.Product;
import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonProperty;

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
