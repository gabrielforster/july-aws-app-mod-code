package com.aws.ecommerce.payments.domain.repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import com.aws.ecommerce.payments.domain.Payment;

public interface PaymentRepository {

  void save(final Payment payment);

  Optional<Payment> findById(final UUID uuid);  

  List<Payment> getAllPayments();
}
