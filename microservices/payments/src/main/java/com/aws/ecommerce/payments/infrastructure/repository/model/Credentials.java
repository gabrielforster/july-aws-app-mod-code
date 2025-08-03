package com.aws.ecommerce.payments.infrastructure.repository.model;

public class Credentials {

  private String username;
  private String password;
  private String engine;
  private String host;
  private String port;
  private String database;

  public Credentials() {
  }

  public String getUsername() {
    return username;
  }

  public void setUsername(String username) {
    this.username = username;
  }

  public String getPassword() {
    return password;
  }

  public void setPassword(String password) {
    this.password = password;
  }

  public String getEngine() {
    return engine;
  }

  public void setEngine(String engine) {
    this.engine = engine;
  }

  public String getHost() {
    return host;
  }

  public void setHost(String host) {
    this.host = host;
  }

  public String getPort() {
    return port;
  }

  public void setPort(String port) {
    this.port = port;
  }

  public String getDatabase() {
    return database;
  }

  public void setDatabase(String database) {
    this.database = database;
  }

  @Override
  public String toString() {
    return "Credentials [username=" + username + ", password=" + password + ", engine=" + engine + ", host=" + host
        + ", port=" + port + ", database=" + database + "]";
  }

}
