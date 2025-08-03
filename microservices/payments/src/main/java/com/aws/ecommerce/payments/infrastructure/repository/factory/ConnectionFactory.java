package com.aws.ecommerce.payments.infrastructure.repository.factory;

import java.sql.Connection;
import java.sql.SQLException;

import javax.sql.DataSource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.aws.ecommerce.payments.infrastructure.repository.model.Credentials;
import com.google.gson.GsonBuilder;
import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;

import software.amazon.awssdk.services.secretsmanager.SecretsManagerClient;
import software.amazon.awssdk.services.secretsmanager.model.GetSecretValueRequest;
import software.amazon.awssdk.services.secretsmanager.model.GetSecretValueResponse;

public class ConnectionFactory extends ConnectionFactoryConfig {
  
  static Logger logger = LoggerFactory.getLogger(ConnectionFactory.class);

  private static final String DB_DRIVER = "com.mysql.cj.jdbc.Driver";
  private static final String AWS_SM_SECRET = "aurora-main-password";

  private static DataSource dataSource = null;

  private ConnectionFactory() {    
  }

  public static Connection getConnection () throws SQLException {
    if (dataSource == null) {
      dataSource = createConnectionPool();
    }
    return dataSource.getConnection();
  }

  private static DataSource createConnectionPool() {
    HikariConfig config = new HikariConfig();    
    Credentials credentials = getAuroraCredentials();

    config.setDriverClassName(DB_DRIVER);
    config.setJdbcUrl(String.format("jdbc:mysql://%s:%s/%s", credentials.getHost(), credentials.getPort(), credentials.getDatabase()));    
    config.setUsername(credentials.getUsername());  
    config.setPassword(credentials.getPassword()); 

    configureConnectionPool(config);
    return new HikariDataSource(config);
  }

  private static Credentials getAuroraCredentials () {
    Credentials credentials = null;
    try {
      SecretsManagerClient client = SecretsManagerClient.builder().build();
      GetSecretValueRequest getSecretValueRequest = GetSecretValueRequest.builder().secretId(AWS_SM_SECRET).build();
      GetSecretValueResponse getSecretValueResponse = client.getSecretValue(getSecretValueRequest);

      credentials = new GsonBuilder().create().fromJson(getSecretValueResponse.secretString(), Credentials.class);
    } catch (Exception e) {
        e.printStackTrace();
        logger.error("Error: " + e.getMessage());
    }    
    return credentials;
  }

}
