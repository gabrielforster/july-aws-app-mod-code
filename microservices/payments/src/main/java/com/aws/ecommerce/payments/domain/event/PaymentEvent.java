package com.aws.ecommerce.payments.domain.event;

import com.aws.ecommerce.payments.domain.Payment;

public interface PaymentEvent {

  void publish(Payment payment);
  
}
