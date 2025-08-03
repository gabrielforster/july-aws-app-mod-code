package com.aws.ecommerce.monolithic.bean;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Objects;
import java.util.UUID;

import com.aws.ecommerce.monolithic.exception.OrderException;

public class Order {
  
  private UUID id;

  private Customer customer;

  private OrderStatus status;

  private List<OrderItem> orderItems;

  private BigDecimal price;

  public Order(final UUID id, final Customer customer, final Product product) {
    this.id = id;
    this.customer = customer;
    this.orderItems = new ArrayList<>(Collections.singletonList(new OrderItem(product)));
    this.status = OrderStatus.CREATED;
    this.price = product.getPrice();
  }

  public Order(final UUID id, final UUID customerId) {
    this.id = id;
    this.customer = new Customer(customerId);
    this.orderItems = new ArrayList<>();
    this.status = OrderStatus.CREATED;
    this.price = BigDecimal.valueOf(0);
  }

  public Order() {
    this.orderItems = new ArrayList<>();
  }

  public void addItem(final Product product) {
    validateState();
    validateProduct(product);

    orderItems.add(new OrderItem(product));
    price = price.add(product.getPrice());
  }  

  public void complete() {
    validateState();
    this.status = OrderStatus.COMPLETED;
  }

  private void validateState() {
    if (OrderStatus.COMPLETED.equals(status)) {
      throw new OrderException("The order is in completed state");
    }
  }

  private void validateProduct(final Product product) {
    if (product == null) {
      throw new OrderException("The product cannot be null");
    }
  }

  public void setId(UUID id) {
    this.id = id;
  }
  
  public UUID getId() {
    return id;
  }

  public void setCustomer(Customer customer) {
    this.customer = customer;
  }

  public Customer getCustomer() {
    return customer;
  }

  public void setStatus(OrderStatus status) {
    this.status = status;
  }

  public OrderStatus getStatus() {
    return status;
  }

  public void setOrderItems(List<OrderItem> orderItems) {
    this.orderItems = orderItems;
  }    

  public List<OrderItem> getOrderItems() {
    return Collections.unmodifiableList(orderItems);
  }

  public void setPrice(BigDecimal price) {
    this.price = price;
  }

  public BigDecimal getPrice() {
    return price;
  }

  @Override
  public int hashCode() {
      return Objects.hash(id, orderItems, price, status);
  }

  @Override
  public boolean equals(Object obj) {
      if (this == obj)
          return true;
      if (!(obj instanceof Order))
          return false;
      Order other = (Order) obj;
      return Objects.equals(id, other.id) && Objects.equals(orderItems, other.orderItems) 
        && Objects.equals(price, other.price) && status == other.status;
  }

  @Override
  public String toString() {
    return "Order [id=" + id + ", status=" + status + ", orderItems=" + orderItems + ", price=" + price + "]";
  }

}
