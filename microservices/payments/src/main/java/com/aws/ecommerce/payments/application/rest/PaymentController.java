package com.aws.ecommerce.payments.application.rest;

import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import org.springframework.http.MediaType;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.aws.ecommerce.payments.application.rest.response.PaymentResponse;
import com.aws.ecommerce.payments.domain.Payment;
import com.aws.ecommerce.payments.domain.service.PaymentService;

@RestController
@RequestMapping("/payments")
public class PaymentController {

  private PaymentService paymentService;

  @Autowired
  public PaymentController(PaymentService paymentService) {
    this.paymentService = paymentService;
  }

  @GetMapping(value = "/{id}", produces = MediaType.APPLICATION_JSON_VALUE)
  PaymentResponse findPaymentById(@PathVariable final UUID id) {
    final Payment payment = this.paymentService.findPaymentById(id);
    return new PaymentResponse(payment);
  }

  @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
  List<PaymentResponse> listPayments() {
    List<PaymentResponse> response = new ArrayList<>();    
    this.paymentService.getAllPayments().forEach(
      payment -> response.add(new PaymentResponse(payment))
    );
    return response;
  }
  
}
