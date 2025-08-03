package com.aws.ecommerce.orders.domain.exception;

public class OrderException extends RuntimeException {
  
  public OrderException(final String message) {
    super(message);
  }
}
