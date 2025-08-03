package com.aws.ecommerce.payments;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.ConfigurableApplicationContext;
import org.springframework.context.annotation.Bean;
import org.springframework.web.filter.CommonsRequestLoggingFilter;

import com.aws.ecommerce.payments.infrastructure.configuration.CustomRequestLoggingFilter;

@SpringBootApplication
public class PaymentsApp {

	public static void main(String[] args) {
		SpringApplication.run(PaymentsApp.class, args);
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
