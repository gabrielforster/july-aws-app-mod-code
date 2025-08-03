package com.aws.ecommerce.orders.infrastructure.messaging;

import java.io.IOException;
import java.util.Date;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Primary;
import org.springframework.stereotype.Component;

import com.aws.ecommerce.orders.domain.Order;
import com.aws.ecommerce.orders.domain.event.OrderEvent;
import com.aws.ecommerce.orders.infrastructure.messaging.eventbridge.schema.PlacedOrder;
import com.aws.ecommerce.orders.infrastructure.messaging.eventbridge.schema.marshaller.Marshaller;

import software.amazon.awssdk.services.eventbridge.EventBridgeClient;
import software.amazon.awssdk.services.eventbridge.model.PutEventsRequest;
import software.amazon.awssdk.services.eventbridge.model.PutEventsRequestEntry;
import software.amazon.awssdk.services.eventbridge.model.PutEventsResponse;
import software.amazon.awssdk.services.eventbridge.model.PutEventsResultEntry;

@Component
@Primary
public class EventBridgeOrderEventBus implements OrderEvent {  

  Logger logger = LoggerFactory.getLogger(EventBridgeOrderEventBus.class);

  private EventBridgeClient eventBridgeClient;

  @Autowired
  public EventBridgeOrderEventBus() {
    this.eventBridgeClient = EventBridgeClient.builder().build();
  }

  @Override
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
            logger.info("OrderPlaced event with order ID " + placedOrder.getOrderId() + " was sent to EventBridge with internal id " + resultEntry.eventId());
          } else {
            logger.error("Injection failed with Error Code: " + resultEntry.errorCode());
          }        
        }      
    } catch (IOException exception) {
      exception.printStackTrace();
      logger.error("ERROR: " + exception.getMessage());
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
