package com.aws.ecommerce.monolithic.service;

import java.util.UUID;

import com.aws.ecommerce.monolithic.bean.Customer;

public interface CustomersACL {

  Customer getCustomerFromMicroservice(final UUID uuid);
}
