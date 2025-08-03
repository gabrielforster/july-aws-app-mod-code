package com.aws.ecommerce.orders.infrastructure.repository;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Primary;
import org.springframework.stereotype.Component;

import com.aws.ecommerce.orders.domain.Order;
import com.aws.ecommerce.orders.domain.OrderItem;
import com.aws.ecommerce.orders.domain.OrderStatus;
import com.aws.ecommerce.orders.domain.Product;
import com.aws.ecommerce.orders.domain.repository.OrderRepository;
import com.aws.ecommerce.orders.infrastructure.repository.ddb.bean.OrderDdbBean;
import com.aws.ecommerce.orders.infrastructure.repository.ddb.bean.OrderItemDdbBean;
import com.aws.ecommerce.orders.infrastructure.repository.ddb.bean.ProductDdbBean;
import com.aws.ecommerce.orders.infrastructure.repository.ddb.enums.EntityType;

import software.amazon.awssdk.enhanced.dynamodb.DynamoDbEnhancedClient;
import software.amazon.awssdk.enhanced.dynamodb.DynamoDbIndex;
import software.amazon.awssdk.enhanced.dynamodb.DynamoDbTable;
import software.amazon.awssdk.enhanced.dynamodb.Key;
import software.amazon.awssdk.enhanced.dynamodb.TableSchema;
import software.amazon.awssdk.enhanced.dynamodb.model.Page;
import software.amazon.awssdk.enhanced.dynamodb.model.PageIterable;
import software.amazon.awssdk.enhanced.dynamodb.model.PutItemEnhancedRequest;
import software.amazon.awssdk.enhanced.dynamodb.model.QueryConditional;
import software.amazon.awssdk.enhanced.dynamodb.model.QueryEnhancedRequest;
import software.amazon.awssdk.services.dynamodb.DynamoDbClient;

@Component
@Primary
public class DynamoDbOrderRepository implements OrderRepository {

  Logger logger = LoggerFactory.getLogger(DynamoDbOrderRepository.class);

  private DynamoDbEnhancedClient ddbEnhancedClient;

  private final String DDB_TABLE_NAME = "appmod-ecommerce-cloudnative-orders";

  private final String DDB_GSI_NAME = "appmod-ecommerce-cloudnative-orders-gsi1";

  private final String ORDER_PREFIX = "o#";

  private final String ORDER_ITEM_PREFIX = "p#";

  private final String PRODUCT_PREFIX = "p#";

  DynamoDbTable<OrderDdbBean> orderTableOrder;

  DynamoDbTable<OrderItemDdbBean> orderTableOrderItem;

  DynamoDbTable<ProductDdbBean> productTableProduct;

  DynamoDbIndex<ProductDdbBean>productGsiProduct;

  @Autowired
  public DynamoDbOrderRepository() {
    this.ddbEnhancedClient = DynamoDbEnhancedClient.builder()
      .dynamoDbClient(DynamoDbClient.builder().build())
      .build();

    this.orderTableOrder = this.ddbEnhancedClient.table(DDB_TABLE_NAME, 
      TableSchema.fromBean(OrderDdbBean.class));  

    this.orderTableOrderItem = this.ddbEnhancedClient.table(DDB_TABLE_NAME, 
      TableSchema.fromBean(OrderItemDdbBean.class));  
    
    this.productTableProduct = this.ddbEnhancedClient.table(DDB_TABLE_NAME, 
      TableSchema.fromBean(ProductDdbBean.class));    

    this.productGsiProduct = this.ddbEnhancedClient.table(DDB_TABLE_NAME, 
      TableSchema.fromBean(ProductDdbBean.class)).index(DDB_GSI_NAME);      
  }

  @Override
  public void save(Order order) {
    logger.info("Saving a new order to DynamoDB");

    final String orderId = ORDER_PREFIX + order.getId().toString();  

    OrderDdbBean orderDdbBean = new OrderDdbBean();
    orderDdbBean.setPk(orderId);
    orderDdbBean.setSk(orderId);
    orderDdbBean.setEntityType(EntityType.ORDER.getEntityType());
    orderDdbBean.setCustomerId(order.getCustomer().getId().toString());
    orderDdbBean.setStatus(order.getStatus().toString());
    orderDdbBean.setPrice(order.getPrice().doubleValue());
    
    PutItemEnhancedRequest<OrderDdbBean> enhancedRequest = PutItemEnhancedRequest.builder(OrderDdbBean.class)
      .item(orderDdbBean)
      .build();

    this.orderTableOrder.putItem(enhancedRequest);

    for (OrderItem oi : order.getOrderItems()) {
      final String orderItemId = ORDER_ITEM_PREFIX + oi.getProductId().toString();

      OrderItemDdbBean orderItemDdbBean = new OrderItemDdbBean();
      orderItemDdbBean.setPk(orderId);
      orderItemDdbBean.setSk(orderItemId);
      orderItemDdbBean.setEntityType(EntityType.ORDER_ITEM.getEntityType());
      orderItemDdbBean.setPrice(oi.getPrice().doubleValue());

      PutItemEnhancedRequest<OrderItemDdbBean> enhancedRequestOrderItem = PutItemEnhancedRequest.builder(OrderItemDdbBean.class)
        .item(orderItemDdbBean)
        .build();

      this.orderTableOrderItem.putItem(enhancedRequestOrderItem);
    }  

    logger.info("Order with ID " + order.getId() + " was saved to DynamoDB");
  }

  @Override
  public Optional<Order> findById(UUID id) {
    Order order = this.getOrderFromDdb(id.toString());
    List<OrderItemDdbBean> orderItemsDdbBean = this.getOrderItemsDdbBean(order.getId().toString());

    for (OrderItemDdbBean orderItem : orderItemsDdbBean) {      
      order.addItem(this.getProductFromDdb(orderItem.getSk()));
    }  
    logger.info("Order with id " + id.toString() + " found in DynamoDB");
    return Optional.of(order);
  }

  private Order getOrderFromDdb(final String id) {
    final String orderId = ORDER_PREFIX + id.toString();  
    QueryConditional keyEqualOrder = QueryConditional.keyEqualTo(Key.builder()
      .partitionValue(orderId)
      .sortValue(orderId)
      .build());

    QueryEnhancedRequest orderQuery = QueryEnhancedRequest.builder()
      .queryConditional(keyEqualOrder)
      .build();

    PageIterable<OrderDdbBean> orderResult = this.orderTableOrder.query(orderQuery);
    OrderDdbBean orderDdbBean = orderResult.stream().findFirst().get().items().stream().findFirst().get();

    Order order = new Order(UUID.fromString(id.toString()), UUID.fromString(orderDdbBean.getCustomerId()));    
    order.setStatus(orderDdbBean.getStatus().equals(OrderStatus.CREATED.toString()) ? OrderStatus.CREATED : OrderStatus.COMPLETED);
    return order;
  }

  private List<OrderItemDdbBean> getOrderItemsDdbBean(final String id) {
    final String orderId = ORDER_PREFIX + id.toString();  

    QueryConditional keyEqualOrderItem = QueryConditional.sortBeginsWith(Key.builder()
      .partitionValue(orderId)
      .sortValue("p#")
      .build());

    QueryEnhancedRequest orderItemQuery = QueryEnhancedRequest.builder()
      .queryConditional(keyEqualOrderItem)
      .build();  

    PageIterable<OrderItemDdbBean> orderItemResult = this.orderTableOrderItem.query(orderItemQuery);  
    return orderItemResult.stream().findFirst().get().items();
  }

  private Product getProductFromDdb(final String productId) {
    QueryConditional keyEqualProduct = QueryConditional.keyEqualTo(Key.builder()
      .partitionValue(productId)
      .sortValue(productId)
      .build());

    QueryEnhancedRequest productQuery = QueryEnhancedRequest.builder()
      .queryConditional(keyEqualProduct)
      .build();

    PageIterable<ProductDdbBean> productResult = this.productTableProduct.query(productQuery);
    ProductDdbBean productDdbBean = productResult.stream().findFirst().get().items().stream().findFirst().get();

    UUID retProductId = this.replaceProductUUIDFromDDB(productDdbBean.getPk());
    return new Product(retProductId, new BigDecimal(productDdbBean.getPrice()), productDdbBean.getName());
  }  

  @Override
  public List<Product> getProducts() {
    logger.info("Searching for all products in DynamoDB...");
    List<Product> products = new ArrayList<>();
    final String productPk = "product";  

    QueryConditional keyEqualProductItem = QueryConditional.keyEqualTo(Key.builder()
      .partitionValue(productPk)
      .build());    

    QueryEnhancedRequest productQuery = QueryEnhancedRequest.builder()
      .queryConditional(keyEqualProductItem)
      .build();  

    Iterable<Page<ProductDdbBean>> productResult = this.productGsiProduct.query(productQuery);   
    List<ProductDdbBean> beans = productResult.iterator().next().items();

    for (ProductDdbBean bean : beans) {
      Product product = new Product(
        this.replaceProductUUIDFromDDB(bean.getPk()), 
        new BigDecimal(bean.getPrice()), 
        bean.getName(), 
        bean.getDescription());
      products.add(product);
    }

    return products;
  }

  private UUID replaceProductUUIDFromDDB(String uuidFromDDB) {
    return UUID.fromString(uuidFromDDB.replace(PRODUCT_PREFIX, ""));
  }

}
