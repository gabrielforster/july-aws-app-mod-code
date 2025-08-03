package com.aws.ecommerce.monolithic.controller.response;

import java.util.UUID;

public class OrderResponse {

  private final UUID id;

  public OrderResponse(final UUID id) {
    this.id = id;
  }

  public UUID getId() {
    return id;
  }
  
}
