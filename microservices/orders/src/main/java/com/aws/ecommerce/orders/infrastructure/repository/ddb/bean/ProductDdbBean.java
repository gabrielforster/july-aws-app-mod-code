package com.aws.ecommerce.orders.infrastructure.repository.ddb.bean;

import software.amazon.awssdk.enhanced.dynamodb.mapper.annotations.DynamoDbAttribute;
import software.amazon.awssdk.enhanced.dynamodb.mapper.annotations.DynamoDbBean;
import software.amazon.awssdk.enhanced.dynamodb.mapper.annotations.DynamoDbPartitionKey;
import software.amazon.awssdk.enhanced.dynamodb.mapper.annotations.DynamoDbSecondaryPartitionKey;
import software.amazon.awssdk.enhanced.dynamodb.mapper.annotations.DynamoDbSecondarySortKey;
import software.amazon.awssdk.enhanced.dynamodb.mapper.annotations.DynamoDbSortKey;

@DynamoDbBean
public class ProductDdbBean {

  private String pk;

  private String sk;

  private String gsi1Pk;

  private String gsi1Sk;

  private String entityType;

  private Double price;

  private String name;

  private String description;

  public ProductDdbBean() {    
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


  public String getGsi1Pk() {
    return gsi1Pk;
  }

  @DynamoDbSecondaryPartitionKey(indexNames = {"appmod-ecommerce-cloudnative-orders-gsi1"})
  @DynamoDbAttribute("gsi1-pk")
  public void setGsi1Pk(String gsi1Pk) {
    this.gsi1Pk = gsi1Pk;
  }

  public String getGsi1Sk() {
    return gsi1Sk;
  }

  @DynamoDbSecondarySortKey(indexNames = {"appmod-ecommerce-cloudnative-orders-gsi1"})
  @DynamoDbAttribute("gsi1-sk")
  public void setGsi1Sk(String gsi1Sk) {
    this.gsi1Sk = gsi1Sk;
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

  public String getName() {
    return name;
  }

  public void setName(String name) {
    this.name = name;
  }

  public String getDescription() {
    return description;
  }

  public void setDescription(String description) {
    this.description = description;
  }  

  @Override
  public String toString() {
    return "ProductDdbBean [pk=" + pk + ", sk=" + sk + ", entityType=" + entityType + ", price="
        + price + ", name=" + name + ", description=" + description + "]";
  } 

}
