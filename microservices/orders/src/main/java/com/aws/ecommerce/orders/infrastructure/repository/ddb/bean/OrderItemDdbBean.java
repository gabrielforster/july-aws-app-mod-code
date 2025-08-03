package com.aws.ecommerce.orders.infrastructure.repository.ddb.bean;

import software.amazon.awssdk.enhanced.dynamodb.mapper.annotations.DynamoDbBean;
import software.amazon.awssdk.enhanced.dynamodb.mapper.annotations.DynamoDbPartitionKey;
import software.amazon.awssdk.enhanced.dynamodb.mapper.annotations.DynamoDbSortKey;

@DynamoDbBean
public class OrderItemDdbBean {

  private String pk;

  private String sk;

  private String entityType;

  private Double price;

  public OrderItemDdbBean() {    
  }

  public OrderItemDdbBean(String pk, String sk, String entityType, Double price) {
    this.pk = pk;
    this.sk = sk;
    this.entityType = entityType;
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

  public Double getPrice() {
    return price;
  }

  public void setPrice(Double price) {
    this.price = price;
  }

  @Override
  public String toString() {
    return "OrderItemDdbBean [pk=" + pk + ", sk=" + sk + ", entityType=" + entityType + ", price=" + price + "]";
  }    

}
