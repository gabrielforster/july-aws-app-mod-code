package com.aws.ecommerce.orders;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.ConfigurableApplicationContext;
import org.springframework.context.annotation.Bean;

import com.aws.ecommerce.orders.infrastructure.configuration.CustomRequestLoggingFilter;

@SpringBootApplication
public class OrdersApp {

	public static void main(String[] args) {
		SpringApplication.run(OrdersApp.class, args);
	}

	@Autowired
	public ConfigurableApplicationContext context;

	@Bean
	public CustomRequestLoggingFilter requestLoggingFilter() {
		CustomRequestLoggingFilter loggingFilter = new CustomRequestLoggingFilter();
		loggingFilter.setIncludeClientInfo(true);
		loggingFilter.setIncludeQueryString(true);
		loggingFilter.setIncludePayload(false);
		loggingFilter.setIncludeHeaders(false);
		return loggingFilter;
	}

}
