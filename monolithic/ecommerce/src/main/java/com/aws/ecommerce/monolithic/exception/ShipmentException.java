package com.aws.ecommerce.monolithic.exception;

public class ShipmentException extends RuntimeException {
  
  public ShipmentException(final String message) {
    super(message);
  }
}
