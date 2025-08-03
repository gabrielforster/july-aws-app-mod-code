package com.aws.ecommerce.monolithic.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.aws.ecommerce.monolithic.bean.Customer;
import com.aws.ecommerce.monolithic.bean.OrderInformation;
import com.aws.ecommerce.monolithic.bean.Payment;
import com.aws.ecommerce.monolithic.bean.Shipment;
import com.aws.ecommerce.monolithic.controller.request.CustomerRequest;
import com.aws.ecommerce.monolithic.controller.request.OrderRequest;
import com.aws.ecommerce.monolithic.controller.request.ProductRequest;
import com.aws.ecommerce.monolithic.controller.response.CustomerResponse;
import com.aws.ecommerce.monolithic.controller.response.OrderInformationResponse;
import com.aws.ecommerce.monolithic.controller.response.OrderResponse;
import com.aws.ecommerce.monolithic.controller.response.PaymentResponse;
import com.aws.ecommerce.monolithic.controller.response.ProductResponse;
import com.aws.ecommerce.monolithic.controller.response.ShipmentResponse;
import com.aws.ecommerce.monolithic.service.EcommerceService;

import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/ecommerce")
public class EcommerceController {

  @Autowired
  private EcommerceService ecommerceService;

  // @PostMapping(value = "/customers", produces = MediaType.APPLICATION_JSON_VALUE, consumes = MediaType.APPLICATION_JSON_VALUE)
  // CustomerResponse createCustomer(@RequestBody final CustomerRequest customerRequest) {
  //   final Customer createdCustomer = this.ecommerceService.createCustomer(customerRequest.getCustomer());
  //   return new CustomerResponse(createdCustomer);
  // }

  // @GetMapping(value = "/customers", produces = MediaType.APPLICATION_JSON_VALUE)
  // List<CustomerResponse> listCustomers() {
  //   List<CustomerResponse> response = new ArrayList<>();    
  //   this.ecommerceService.getAllCustomers().forEach(
  //     customer -> response.add(new CustomerResponse(customer))
  //   );
  //   return response;
  // }

  @GetMapping(value = "/products", produces = MediaType.APPLICATION_JSON_VALUE)
  List<ProductResponse> listProducts() {
    List<ProductResponse> response = new ArrayList<>();    
    this.ecommerceService.getAllProducts().forEach(
      product -> response.add(new ProductResponse(product))
    );
    return response;
  }

  @PostMapping(value = "/orders", produces = MediaType.APPLICATION_JSON_VALUE, consumes = MediaType.APPLICATION_JSON_VALUE)
  OrderResponse createOrder(@RequestBody final OrderRequest orderRequest) {
    final UUID id = this.ecommerceService.createOrder(orderRequest.getCustomer(), orderRequest.getProduct());
    return new OrderResponse(id);
  }

  @PostMapping(value = "/orders/{id}/products", consumes = MediaType.APPLICATION_JSON_VALUE)
  void addProduct(@PathVariable final UUID id, @RequestBody final ProductRequest productRequest) {
    this.ecommerceService.addProduct(id, productRequest.getProduct());
  }

  @PostMapping("/orders/{id}/complete")
  OrderInformationResponse completeOrder(@PathVariable final UUID id) {
    OrderInformation orderInformation = this.ecommerceService.completeOrder(id);
    return new OrderInformationResponse(orderInformation);
  }

  // @GetMapping(value = "/payments/{id}", produces = MediaType.APPLICATION_JSON_VALUE)
  // PaymentResponse findPaymentById(@PathVariable final UUID id) {
  //   final Payment payment = this.ecommerceService.findPaymentById(id);
  //   return new PaymentResponse(payment);
  // }

  // @GetMapping(value = "/payments", produces = MediaType.APPLICATION_JSON_VALUE)
  // List<PaymentResponse> listPayments() {
  //   List<PaymentResponse> response = new ArrayList<>();    
  //   this.ecommerceService.getAllPayments().forEach(
  //     payment -> response.add(new PaymentResponse(payment))
  //   );
  //   return response;
  // }

  // @GetMapping(value = "/shipments/{id}", produces = MediaType.APPLICATION_JSON_VALUE)
  // ShipmentResponse findShipmentsById(@PathVariable final UUID id) {
  //   final Shipment shipment = this.ecommerceService.findShipmentById(id);
  //   return new ShipmentResponse(shipment);
  // }

  // @GetMapping(value = "/shipments", produces = MediaType.APPLICATION_JSON_VALUE)
  // List<ShipmentResponse> listShipments() {
  //   List<ShipmentResponse> response = new ArrayList<>();    
  //   this.ecommerceService.getAllShipments().forEach(
  //     shipment -> response.add(new ShipmentResponse(shipment))
  //   );
  //   return response;
  // }

}
