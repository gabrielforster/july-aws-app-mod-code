package com.aws.ecommerce.orders.domain.service;

import java.util.List;
import java.util.UUID;

import com.aws.ecommerce.orders.domain.Customer;
import com.aws.ecommerce.orders.domain.Order;
import com.aws.ecommerce.orders.domain.Product;
import com.aws.ecommerce.orders.domain.event.OrderEvent;
import com.aws.ecommerce.orders.domain.repository.OrderRepository;

public class DomainOrderService implements OrderService {

  private OrderRepository orderRepository;

  private OrderEvent orderEvent;

  public DomainOrderService(final OrderRepository orderRepository, final OrderEvent orderEvent) {
    this.orderRepository = orderRepository;
    this.orderEvent = orderEvent;
  }

  @Override
  public UUID createOrder(final Customer customer, final Product product) {
    final Order order = new Order(UUID.randomUUID(), customer, product);
    orderRepository.save(order);
    return order.getId();
  }

  @Override
  public void addProduct(final UUID id, final Product product) {
    final Order order = getOrder(id);
    order.addItem(product);
    orderRepository.save(order);
  }

  @Override
  public void completeOrder(final UUID id) {
    final Order order = getOrder(id);
    order.complete();
    orderRepository.save(order);
    orderEvent.publish(order);
  }

  @Override
  public void deleteProduct(final UUID id, final UUID productId) {
    final Order order = getOrder(id);
    order.removeItem(productId);
    orderRepository.save(order);
  }

  @Override
  public List<Product> getProducts() {
    return orderRepository.getProducts();
  }

  private Order getOrder(final UUID id) {
    return orderRepository.findById(id)
    .orElseThrow(() -> new RuntimeException("Order with given id does not exist"));
  }
  
}
