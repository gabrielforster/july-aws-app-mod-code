package com.aws.ecommerce.payments.application.messaging;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.UUID;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.aws.ecommerce.payments.domain.service.PaymentService;
import com.aws.ecommerce.payments.infrastructure.messaging.eventbridge.schema.AWSEvent;
import com.aws.ecommerce.payments.infrastructure.messaging.eventbridge.schema.PlacedOrder;
import com.aws.ecommerce.payments.infrastructure.messaging.eventbridge.schema.marshaller.Marshaller;
import com.fasterxml.jackson.databind.ObjectMapper;

import io.awspring.cloud.sqs.annotation.SqsListener;

@Component
public class SqsOrderPlacedMessaging {
  
  Logger logger = LoggerFactory.getLogger(SqsOrderPlacedMessaging.class);

  private static final String SQS_QUEUE_NAME = "appmod-ecommerce-cloudnative-placed-orders-queue";

  private PaymentService paymentService;

  @Autowired
  public SqsOrderPlacedMessaging(PaymentService paymentService) {
    this.paymentService = paymentService;
  }

  @SqsListener(SQS_QUEUE_NAME)
  public void listenForPlacedOrders(String message) {
    try {
      this.processPayment(message);
    } catch (Exception e) {
      e.printStackTrace();
      logger.error("ERROR: " + e.getMessage());
    }
  }

  private void processPayment(final String message) throws IOException{
    AWSEvent<PlacedOrder> placedOrderEvent = Marshaller.unmarshalEvent(this.getInputStreamFromMessage(message), PlacedOrder.class);
    UUID orderId = UUID.fromString(placedOrderEvent.getDetail().getOrderId());
    UUID customerId = UUID.fromString(placedOrderEvent.getDetail().getCustomerId());
    BigDecimal price = new BigDecimal(placedOrderEvent.getDetail().getPrice());

    logger.info("OrderPlaced with ID: " + orderId + " pooled from SQS");

    this.paymentService.processPayment(orderId, customerId, price);
  }

  private ByteArrayInputStream getInputStreamFromMessage(final String message) throws IOException {    
    ObjectMapper objectMapper = new ObjectMapper();
    Object input = new ObjectMapper().readValue(message,Object.class);
    byte[] writeValueAsBytes = objectMapper.writeValueAsBytes(input);  
    return new ByteArrayInputStream(writeValueAsBytes);
  }

}
