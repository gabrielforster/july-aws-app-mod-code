package com.aws.ecommerce.monolithic.dao;

import java.sql.Connection;
import java.sql.SQLException;

import javax.sql.DataSource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.aws.ecommerce.monolithic.bean.Credentials;
import com.google.gson.GsonBuilder;
import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;

import software.amazon.awssdk.services.secretsmanager.SecretsManagerClient;
import software.amazon.awssdk.services.secretsmanager.model.GetSecretValueRequest;
import software.amazon.awssdk.services.secretsmanager.model.GetSecretValueResponse;

public class ConnectionFactory extends ConnectionFactoryConfig {

  static Logger logger = LoggerFactory.getLogger(ConnectionFactory.class);

  private static final String DB_DRIVER = "com.mysql.cj.jdbc.Driver";
  
  private static DataSource dataSource = null;

  private static String awsSmSecret;

  private ConnectionFactory() {
  }

  public static Connection getConnection (String smCredsName) throws SQLException {
    awsSmSecret = smCredsName;
    if (dataSource == null) {
      dataSource = createConnectionPool();
    }
    return dataSource.getConnection();
  }

  private static DataSource createConnectionPool() {
    HikariConfig config = new HikariConfig();    
    Credentials credentials = getDatabaseCredentials();

    config.setDriverClassName(DB_DRIVER);
    config.setJdbcUrl(String.format("jdbc:mysql://%s:%s/%s", credentials.getHost(), credentials.getPort(), credentials.getDatabase()));    
    config.setUsername(credentials.getUsername());  
    config.setPassword(credentials.getPassword()); 

    configureConnectionPool(config);
    return new HikariDataSource(config);
  }

  private static Credentials getDatabaseCredentials () {
    if (awsSmSecret.equals("local")) {
      return getLocalCredentials();
    } else {
      return getAuroraCredentials();
    }
  }

  private static Credentials getAuroraCredentials () {
    logger.info("Getting AWS Secrets Manager secret to connect to Aurora...");
    Credentials credentials = null;
    try {
      SecretsManagerClient client = SecretsManagerClient.builder().build();
      GetSecretValueRequest getSecretValueRequest = GetSecretValueRequest.builder().secretId(awsSmSecret).build();
      GetSecretValueResponse getSecretValueResponse = client.getSecretValue(getSecretValueRequest);

      credentials = new GsonBuilder().create().fromJson(getSecretValueResponse.secretString(), Credentials.class);
    } catch (Exception e) {
        e.printStackTrace();
        logger.info("Error: " + e.getMessage());
    }    
    return credentials;
  }

  private static Credentials getLocalCredentials () {
    logger.info("Getting local credentials to connect to local MySQL DB instance...");
    Credentials credentials = new Credentials();
    credentials.setHost("127.0.0.1");
    credentials.setPort("3306");
    credentials.setDatabase("ecommerce");
    credentials.setUsername("root");
    credentials.setPassword("somepassword");
    credentials.setEngine("mysql-container");
    return credentials;
  }

}
