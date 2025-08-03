package com.aws.ecommerce.orders.application;

import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.aws.ecommerce.orders.application.request.OrderRequest;
import com.aws.ecommerce.orders.application.request.ProductRequest;
import com.aws.ecommerce.orders.application.response.OrderResponse;
import com.aws.ecommerce.orders.application.response.ProductResponse;
import com.aws.ecommerce.orders.domain.service.OrderService;

@RestController
@RequestMapping("/orders")
public class OrderController {

  private OrderService orderService;

  @Autowired
  public OrderController(OrderService orderService) {
    this.orderService = orderService;
  }

  @PostMapping(produces = MediaType.APPLICATION_JSON_VALUE, consumes = MediaType.APPLICATION_JSON_VALUE)
  OrderResponse createOrder(@RequestBody final OrderRequest orderRequest) {
    final UUID id = this.orderService.createOrder(orderRequest.getCustomer(), orderRequest.getProduct());
    return new OrderResponse(id);
  }

  @PostMapping(value = "/{id}/products", consumes = MediaType.APPLICATION_JSON_VALUE)
  void addProduct(@PathVariable final UUID id, @RequestBody final ProductRequest productRequest) {
    this.orderService.addProduct(id, productRequest.getProduct());
  }

  @DeleteMapping(value = "/{id}/products", consumes = MediaType.APPLICATION_JSON_VALUE)
  void deleteProduct(@PathVariable final UUID id, @RequestParam final UUID productId) {
    orderService.deleteProduct(id, productId);
  }

  @PostMapping("/{id}/complete")
  void completeOrder(@PathVariable final UUID id) {
    orderService.completeOrder(id);
  }

  @GetMapping(value = "/products", produces = MediaType.APPLICATION_JSON_VALUE)
  List<ProductResponse> listProducts() {
    List<ProductResponse> response = new ArrayList<>();
    orderService.getProducts().forEach(
      product -> response.add(new ProductResponse(product))
    );
    return response;
  }

}
