package com.aws.ecommerce.payments.infrastructure.messaging;

import java.io.IOException;
import java.util.Date;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Primary;
import org.springframework.stereotype.Component;

import com.aws.ecommerce.payments.domain.Payment;
import com.aws.ecommerce.payments.domain.event.PaymentEvent;
import com.aws.ecommerce.payments.infrastructure.messaging.eventbridge.schema.PaymentProcessed;
import com.aws.ecommerce.payments.infrastructure.messaging.eventbridge.schema.marshaller.Marshaller;

import software.amazon.awssdk.services.eventbridge.EventBridgeClient;
import software.amazon.awssdk.services.eventbridge.model.PutEventsRequest;
import software.amazon.awssdk.services.eventbridge.model.PutEventsRequestEntry;
import software.amazon.awssdk.services.eventbridge.model.PutEventsResponse;
import software.amazon.awssdk.services.eventbridge.model.PutEventsResultEntry;

@Component
@Primary
public class EventBridgePaymentProcessedMessaging implements PaymentEvent{ 

  Logger logger = LoggerFactory.getLogger(EventBridgePaymentProcessedMessaging.class);

  private EventBridgeClient eventBridgeClient;

  @Autowired
  public EventBridgePaymentProcessedMessaging() {
    this.eventBridgeClient = EventBridgeClient.builder().build();
  }

  @Override
  public void publish(Payment payment) {
    try {
      PaymentProcessed paymentProcessed = this.createPaymentProcessed(payment);
      final String detail = Marshaller.marshal(paymentProcessed);

      PutEventsRequestEntry requestEntry = PutEventsRequestEntry.builder()
        .source("ecommerce.svc.payment")
        .detailType("Payment Processed")
        .detail(detail)
        .eventBusName("appmod-ecommerce-cloudnative-bus")
        .build();

        PutEventsRequest eventsRequest = PutEventsRequest.builder()
          .entries(requestEntry)
          .build();

        PutEventsResponse response = this.eventBridgeClient.putEvents(eventsRequest);

        for (PutEventsResultEntry resultEntry : response.entries()) {
          if (resultEntry.eventId() != null) {
            logger.info("Payment processed event with payment ID " + paymentProcessed.getPaymentId() + " was sent to EventBridge with internal id " + resultEntry.eventId());
          } else {
            logger.info("Injection failed with Error Code: " + resultEntry.errorCode());
          }        
        }      
    } catch (IOException exception) {
      exception.printStackTrace();
      logger.error("ERROR: " + exception.getMessage());
    } 
  }  

  private PaymentProcessed createPaymentProcessed(final Payment payment) {
    PaymentProcessed paymentProcessed = new PaymentProcessed();
    paymentProcessed.setPaymentId(payment.getId().toString());
    paymentProcessed.setOrderId(payment.getOrderId().toString());
    paymentProcessed.setCustomerId(payment.getCustomerId().toString());
    paymentProcessed.setTotal(payment.getTotal().doubleValue());
    paymentProcessed.setCreatedAt(new Date());
    return paymentProcessed;  
  }

}
