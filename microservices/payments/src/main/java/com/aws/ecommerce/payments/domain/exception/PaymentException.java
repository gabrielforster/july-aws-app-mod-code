package com.aws.ecommerce.payments.domain.exception;

public class PaymentException extends RuntimeException {
  
  public PaymentException(final String message) {
    super(message);
  }
}
