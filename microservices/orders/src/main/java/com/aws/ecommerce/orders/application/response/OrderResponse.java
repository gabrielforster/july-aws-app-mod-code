package com.aws.ecommerce.orders.application.response;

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
