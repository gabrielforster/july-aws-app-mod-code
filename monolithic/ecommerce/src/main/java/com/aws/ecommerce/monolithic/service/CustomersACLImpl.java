package com.aws.ecommerce.monolithic.service;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.UUID;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

import com.aws.ecommerce.monolithic.bean.Customer;
import com.google.gson.Gson;

@Component
public class CustomersACLImpl implements CustomersACL{

  Logger logger = LoggerFactory.getLogger(CustomersACLImpl.class);

  // Add the created API Gateway Endpoint URL
  // This is only for learning purposes. In a real implementation this could be injected via env var.
  private final String API_GATEWAY_URL = "https://o7jjqhc2t4.execute-api.us-east-1.amazonaws.com/prod";

  @Override
  public Customer getCustomerFromMicroservice(final UUID uuid) {
    logger.info("Getting customer information from API Gateway proxy...");
    HttpURLConnection con = null;
    final String getCustomerEndpoint = API_GATEWAY_URL + "/ecommerce/customers/" + uuid.toString();

    try {
      URL url = new URL(getCustomerEndpoint);
      
      con = (HttpURLConnection) url.openConnection();
      con.setRequestMethod("GET");
      con.connect();

      BufferedReader br = new BufferedReader(new InputStreamReader(con.getInputStream()));
      StringBuilder sb = new StringBuilder();
      String line;

      while ((line = br.readLine()) != null) {
          sb.append(line+"\n");
      }

      br.close();

      Customer customer = new Gson().fromJson(sb.toString(), Customer.class);
      logger.info("Customer retrieved from microservice through API Gateway proxy: " + customer.toString());
      return customer;
    } catch (IOException e) {
      e.printStackTrace();
			logger.error(e.getMessage());
    } finally {
      if (con != null) {
        try {
            con.disconnect();
        } catch (Exception ex) {
          ex.printStackTrace();
          logger.error(ex.getMessage());
        }
      }
    }
    return null;
  }
}
