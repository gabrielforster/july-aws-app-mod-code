package com.aws.ecommerce.orders.domain.event;

import com.aws.ecommerce.orders.domain.Order;

public interface OrderEvent {
  
  void publish(final Order order);
}
