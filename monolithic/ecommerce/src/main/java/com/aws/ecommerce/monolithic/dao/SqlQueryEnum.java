package com.aws.ecommerce.monolithic.dao;

public enum SqlQueryEnum {
  
	CUSTOMER_INSERT("INSERT INTO customers (customer_id, name, email, country) VALUES (?, ?, ?, ?)"),

	CUSTOMER_FIND_ALL("SELECT * FROM customers"),

	CUSTOMER_FIND_BY_ID("SELECT * FROM customers WHERE customer_id = ?"),

	PRODUCTS_FIND_ALL("SELECT * FROM products"),

	ORDERS_INSERT("INSERT INTO orders (order_id, status, price, customer_id) VALUES (?, ?, ?, ?)"),

	ORDER_ITEMS_INSERT("INSERT INTO order_items (order_id, product_id, price) VALUES (?, ?, ?)"),

	ORDER_FIND_BY_ID(
		"SELECT orders.order_id as order_id, orders.status as order_status, orders.price as order_price, orders.customer_id as customer_id, " +
		"products.product_id as product_id, products.name as product_name,  products.price as product_price " +
		"FROM orders " +
		"JOIN order_items ON order_items.order_id = orders.order_id " +
		"JOIN products ON order_items.product_id = products.product_id " +
		"WHERE orders.order_id = ?"),

	ORDER_UPDATE_PRICE("UPDATE orders SET price = ? WHERE order_id = ?"), 

	ORDER_UPDATE_STATUS("UPDATE orders SET status = ? WHERE order_id = ?"), 

  PAYMENT_INSERT("INSERT INTO payments (payment_id, order_id, customer_id, status, total) VALUES (?, ?, ?, ?, ?)"),

  PAYMENT_FIND_BY_ID("SELECT * FROM payments WHERE payment_id = ?"),

	PAYMENTS_FIND_ALL("SELECT * FROM payments"),

	SHIPMENT_INSERT("INSERT INTO shipments (shipment_id, payment_id, order_id, customer_id, status, total) VALUES (?, ?, ?, ?, ?, ?)"),

  SHIPMENT_FIND_BY_ID("SELECT * FROM shipments WHERE shipment_id = ?"),
	
	SHIPMENTS_FIND_ALL("SELECT * FROM shipments"),;	

  private final String query;
	
	SqlQueryEnum(final String query) {
		this.query = query;
	}
	
	public String getQuery() {
		return query;
	}	
}
