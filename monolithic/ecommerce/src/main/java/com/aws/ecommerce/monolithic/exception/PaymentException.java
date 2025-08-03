package com.aws.ecommerce.monolithic.exception;

public class PaymentException extends RuntimeException {
  
  public PaymentException(final String message) {
    super(message);
  }
}
