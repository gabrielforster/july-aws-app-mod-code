package com.aws.ecommerce.payments.domain.service;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

import com.aws.ecommerce.payments.domain.Payment;
import com.aws.ecommerce.payments.domain.event.PaymentEvent;
import com.aws.ecommerce.payments.domain.repository.PaymentRepository;

public class DomainPaymentService implements PaymentService{  

  private PaymentRepository paymentRepository;

  private PaymentEvent paymentEvent;  

  public DomainPaymentService(final PaymentRepository paymentRepository, final PaymentEvent paymentEvent) {
    this.paymentRepository = paymentRepository;
    this.paymentEvent = paymentEvent;    
  }

  @Override
  public void processPayment(final UUID orderId, final UUID customerId, final BigDecimal total) {    
    Payment payment = new Payment(UUID.randomUUID(), orderId, customerId, total);
    payment.processPayment();

    this.paymentRepository.save(payment);
    this.paymentEvent.publish(payment);
  }

  @Override
  public Payment findPaymentById(final UUID paymentId) {
    return this.paymentRepository.findById(paymentId)
      .orElseThrow(() -> new RuntimeException("Payment with given id does not exist"));
  }  

  @Override
  public List<Payment> getAllPayments() {
    return this.paymentRepository.getAllPayments();
  }
  
}
