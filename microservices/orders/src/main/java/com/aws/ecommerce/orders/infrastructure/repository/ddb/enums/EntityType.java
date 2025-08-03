package com.aws.ecommerce.orders.infrastructure.repository.ddb.enums;

public enum EntityType {

  PRODUCT("product"),

  ORDER("order"),

  ORDER_ITEM("orderItem");

  private final String entityType;
	
	EntityType(final String entityType) {
		this.entityType = entityType;
	}
	
	public String getEntityType() {
		return entityType;
	}	

}
