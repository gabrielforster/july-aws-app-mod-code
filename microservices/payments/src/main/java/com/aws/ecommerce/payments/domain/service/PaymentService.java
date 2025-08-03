package com.aws.ecommerce.payments.domain.service;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

import com.aws.ecommerce.payments.domain.Payment;

public interface PaymentService {

  void processPayment(final UUID orderId, final UUID customerId, final BigDecimal total);  

  Payment findPaymentById(final UUID paymentId);

  List<Payment> getAllPayments();
}
