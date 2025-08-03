package com.aws.ecommerce.monolithic.service;

import java.io.IOException;
import java.util.Date;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Primary;
import org.springframework.stereotype.Component;

import com.aws.ecommerce.monolithic.bean.Order;
import com.aws.ecommerce.monolithic.service.eventbridge.schema.PlacedOrder;
import com.aws.ecommerce.monolithic.service.eventbridge.schema.marshaller.Marshaller;

import software.amazon.awssdk.services.eventbridge.EventBridgeClient;
import software.amazon.awssdk.services.eventbridge.model.PutEventsRequest;
import software.amazon.awssdk.services.eventbridge.model.PutEventsRequestEntry;
import software.amazon.awssdk.services.eventbridge.model.PutEventsResponse;
import software.amazon.awssdk.services.eventbridge.model.PutEventsResultEntry;

@Component
public class EventBridgeOrderEventBus {  

  private EventBridgeClient eventBridgeClient;

  @Autowired
  public EventBridgeOrderEventBus() {
    this.eventBridgeClient = EventBridgeClient.builder().build();
  }

  
  public void publish(Order order) { 
    try {
      PlacedOrder placedOrder = this.createPlacedOrder(order);
      final String detail = Marshaller.marshal(placedOrder);

      PutEventsRequestEntry requestEntry = PutEventsRequestEntry.builder()
        .source("ecommerce.svc.orders")
        .detailType("Order Placed")
        .detail(detail)
        .eventBusName("appmod-ecommerce-cloudnative-bus")
        .build();

        PutEventsRequest eventsRequest = PutEventsRequest.builder()
          .entries(requestEntry)
          .build();

        PutEventsResponse response = this.eventBridgeClient.putEvents(eventsRequest);

        for (PutEventsResultEntry resultEntry : response.entries()) {
          if (resultEntry.eventId() != null) {
            System.out.println("OrderPlaced event with order ID " + placedOrder.getOrderId() + " was sent to EventBridge with internal id " + resultEntry.eventId());
          } else {
            System.out.println("Injection failed with Error Code: " + resultEntry.errorCode());
          }        
        }      
    } catch (IOException exception) {
      exception.printStackTrace();
      System.out.println("ERROR: " + exception.getMessage());
    } 
  }

  private PlacedOrder createPlacedOrder(final Order order) {
    PlacedOrder placedOrder = new PlacedOrder();
    placedOrder.setOrderId(order.getId().toString());
    placedOrder.setCustomerId(order.getCustomer().getId().toString());
    placedOrder.setPrice(order.getPrice().doubleValue());
    placedOrder.setCreatedAt(new Date());
    return placedOrder;  
  }
  
}

