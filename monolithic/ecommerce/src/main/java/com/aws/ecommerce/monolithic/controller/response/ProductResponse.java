package com.aws.ecommerce.monolithic.controller.response;

import java.math.BigDecimal;
import java.util.Objects;
import java.util.UUID;

import com.aws.ecommerce.monolithic.bean.Product;

public class ProductResponse {

  private UUID id;

  private BigDecimal price;

  private String name;

  private String description;

  public ProductResponse(Product product) {
    this.id = product.getId();
    this.name = product.getName();
    this.description = product.getDescription();
    this.price = product.getPrice();
  }

  public UUID getId() {
    return id;
  }

  public void setId(UUID id) {
    this.id = id;
  }

  public BigDecimal getPrice() {
    return price;
  }

  public void setPrice(BigDecimal price) {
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
  public int hashCode() {
    return Objects.hash(id, name, description, price);
  }

  @Override
  public boolean equals(Object obj) {
      if (this == obj)
          return true;
      if (!(obj instanceof ProductResponse))
          return false;
          ProductResponse other = (ProductResponse) obj;
      return Objects.equals(id, other.id) && Objects.equals(name, other.name) && Objects.equals(description, other.description) && price == other.price;
  }

  @Override
  public String toString() {
    return "ProductResponse [id=" + id + ", name=" + name + ", description=" + description + ", price=" + price + "]";
  }  

}
