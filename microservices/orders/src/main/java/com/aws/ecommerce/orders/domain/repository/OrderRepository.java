package com.aws.ecommerce.orders.domain.repository;

import java.util.Optional;
import java.util.UUID;
import java.util.List;

import com.aws.ecommerce.orders.domain.Product;
import com.aws.ecommerce.orders.domain.Order;

public interface OrderRepository {
  
  Optional<Order> findById(UUID id);

  void save(Order order);

  List<Product> getProducts();
}
