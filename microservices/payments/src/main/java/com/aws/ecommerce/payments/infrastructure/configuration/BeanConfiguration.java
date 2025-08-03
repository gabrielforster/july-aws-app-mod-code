package com.aws.ecommerce.payments.infrastructure.configuration;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;

import com.aws.ecommerce.payments.PaymentsApp;
import com.aws.ecommerce.payments.domain.event.PaymentEvent;
import com.aws.ecommerce.payments.domain.repository.PaymentRepository;
import com.aws.ecommerce.payments.domain.service.DomainPaymentService;
import com.aws.ecommerce.payments.domain.service.PaymentService;

@Configuration
@ComponentScan(basePackageClasses = PaymentsApp.class)
public class BeanConfiguration {

  @Bean
  PaymentService paymentService(final PaymentRepository paymentRepository, final PaymentEvent paymentEvent) {
    return new DomainPaymentService(paymentRepository, paymentEvent);
  }
  
}
