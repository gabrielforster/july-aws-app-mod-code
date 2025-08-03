package com.aws.ecommerce.monolithic.exception;

public class OrderException extends RuntimeException {
  
  public OrderException(final String message) {
    super(message);
  }
}
