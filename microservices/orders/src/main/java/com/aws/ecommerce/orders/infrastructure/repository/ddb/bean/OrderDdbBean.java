package com.aws.ecommerce.orders.infrastructure.repository.ddb.bean;

import software.amazon.awssdk.enhanced.dynamodb.mapper.annotations.DynamoDbBean;
import software.amazon.awssdk.enhanced.dynamodb.mapper.annotations.DynamoDbPartitionKey;
import software.amazon.awssdk.enhanced.dynamodb.mapper.annotations.DynamoDbSortKey;

@DynamoDbBean
public class OrderDdbBean {
  
  private String pk;

  private String sk;

  private String entityType;

  private String customerId;

  private String status;

  private Double price;

  public OrderDdbBean() {
  }

  public OrderDdbBean(String pk, String customerId, String status, Double price) {
    this.pk = pk;
    this.customerId = customerId;
    this.status = status;
    this.price = price;
  }  

  public OrderDdbBean(String pk, String sk, String customerId, String entityType, String status, Double price) {
    this.pk = pk;
    this.sk = sk;
    this.entityType = entityType;
    this.customerId = customerId;
    this.status = status;
    this.price = price;
  }

  public String getPk() {
    return pk;
  }

  @DynamoDbPartitionKey
  public void setPk(String pk) {
    this.pk = pk;
  }

  public String getSk() {
    return sk;
  }

  @DynamoDbSortKey
  public void setSk(String sk) {
    this.sk = sk;
  }

  public String getEntityType() {
    return entityType;
  }

  public void setEntityType(String entityType) {
    this.entityType = entityType;
  } 

  public String getCustomerId() {
    return customerId;
  }

  public void setCustomerId(String customerId) {
    this.customerId = customerId;
  } 

  public String getStatus() {
    return status;
  }

  public void setStatus(String status) {
    this.status = status;
  }

  public Double getPrice() {
    return price;
  }

  public void setPrice(Double price) {
    this.price = price;
  }

  @Override
  public String toString() {
    return "OrderDdbBean [pk=" + pk + ", sk=" + sk + ", entityType=" + entityType + ", status=" + status + ", price="
        + price + "]";
  }

}
