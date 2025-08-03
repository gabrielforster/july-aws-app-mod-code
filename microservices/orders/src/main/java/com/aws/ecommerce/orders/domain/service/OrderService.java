package com.aws.ecommerce.orders.domain.service;

import java.util.UUID;
import java.util.List;

import com.aws.ecommerce.orders.domain.Customer;
import com.aws.ecommerce.orders.domain.Product;

public interface OrderService {

  UUID createOrder(final Customer customer, final Product product);

  void addProduct(final UUID id, final Product product);

  void completeOrder(final UUID id);

  void deleteProduct(final UUID id, final UUID productId);

  List<Product> getProducts();  
}
