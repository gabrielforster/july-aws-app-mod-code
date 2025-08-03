package com.aws.ecommerce.orders.infrastructure.configuration;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;

import com.aws.ecommerce.orders.OrdersApp;
import com.aws.ecommerce.orders.domain.event.OrderEvent;
import com.aws.ecommerce.orders.domain.repository.OrderRepository;
import com.aws.ecommerce.orders.domain.service.DomainOrderService;
import com.aws.ecommerce.orders.domain.service.OrderService;

@Configuration
@ComponentScan(basePackageClasses = OrdersApp.class)
public class BeanConfiguration {

  @Bean
  OrderService orderService(final OrderRepository orderRepository, final OrderEvent orderEvent) {
    return new DomainOrderService(orderRepository, orderEvent);
  }
  
}
