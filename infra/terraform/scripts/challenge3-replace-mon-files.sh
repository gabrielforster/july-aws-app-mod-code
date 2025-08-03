#!/bin/bash

TIMEFORMAT='=> Updating monolithic app files for challenge 3 done in %0lR'

time {
  echo -e "Starting updating monolithic app Java files..."

  cp -f \
  ../utils/monolithic-app-files-lab3/EcommerceController.java \
  ../../monolithic/ecommerce/src/main/java/com/aws/ecommerce/monolithic/controller/EcommerceController.java

  cp -f \
  ../utils/monolithic-app-files-lab3/EcommerceService.java \
  ../../monolithic/ecommerce/src/main/java/com/aws/ecommerce/monolithic/service/EcommerceService.java

  cp -f \
  ../utils/monolithic-app-files-lab3/EcommerceServiceImpl.java \
  ../../monolithic/ecommerce/src/main/java/com/aws/ecommerce/monolithic/service/EcommerceServiceImpl.java

    cp -f \
  ../utils/monolithic-app-files-lab3/EcommerceDao.java \
  ../../monolithic/ecommerce/src/main/java/com/aws/ecommerce/monolithic/dao/EcommerceDao.java

  cp -f \
  ../utils/monolithic-app-files-lab3/EcommerceDaoImpl.java \
  ../../monolithic/ecommerce/src/main/java/com/aws/ecommerce/monolithic/dao/EcommerceDaoImpl.java

  echo -e "Updating monolithic app Java files done"
}