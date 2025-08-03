package com.aws.ecommerce.payments.infrastructure.repository.enums;

public enum SqlQueryEnum {
  
  PAYMENT_INSERT("INSERT INTO payments (payment_id, order_id, customer_id, status, total) VALUES (?, ?, ?, ?, ?)"),

  PAYMENT_FIND_BY_ID("SELECT * FROM payments WHERE payment_id = ?"),
	
	PAYMENTS_FIND_ALL("SELECT * FROM payments"),;	

  private final String query;
	
	SqlQueryEnum(final String query) {
		this.query = query;
	}
	
	public String getQuery() {
		return query;
	}	
}
