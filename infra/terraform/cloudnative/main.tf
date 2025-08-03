module "vpc" {
  source                          = "./modules/vpc"
  project_id                      = var.project_id
  availability_zones              = [format("%sa", var.aws_region), format("%sb", var.aws_region)]
  vpc_cidr                        = "10.0.0.0/16"
  public_subnet_cidrs             = ["10.0.1.0/24", "10.0.2.0/24"]
  private_app_eks_cp_subnet_cidrs = ["10.0.3.0/24", "10.0.4.0/24"]
  private_app_subnet_cidrs        = ["10.0.5.0/24", "10.0.6.0/24"]
  private_db_subnet_cidrs         = ["10.0.7.0/24", "10.0.8.0/24"]
}

module "iam" {
  source     = "./modules/iam"
  project_id = var.project_id
}

module "eks" {
  source                               = "./modules/eks"
  cluster_name                         = "eks-sandbox-cluster"
  public_subnets                       = module.vpc.public_app_subnet
  private_subnets                      = module.vpc.private_app_subnet
  eks_cluster_role                     = module.iam.eks_cluster_role
  ng_graviton                          = var.is_graviton
  eks_node_group_role                  = module.iam.eks_node_group_role
  db_security_group                    = module.vpc.db_security_group
  eks_orders_dev_pod_identity_role     = module.iam.eks_orders_dev_pod_identity_role
  eks_payments_dev_pod_identity_role   = module.iam.eks_payments_dev_pod_identity_role
  eks_shipments_dev_pod_identity_role  = module.iam.eks_shipments_dev_pod_identity_role
  eks_customers_dev_pod_identity_role  = module.iam.eks_customers_dev_pod_identity_role
  eks_orders_prod_pod_identity_role    = module.iam.eks_orders_prod_pod_identity_role
  eks_payments_prod_pod_identity_role  = module.iam.eks_payments_prod_pod_identity_role
  eks_shipments_prod_pod_identity_role = module.iam.eks_shipments_prod_pod_identity_role
  eks_customers_prod_pod_identity_role = module.iam.eks_customers_prod_pod_identity_role
  ecommerce_dev_namespace              = "ecommerce-sandbox"
  ecommerce_prod_namespace             = "ecommerce-prod"
  orders_sa                            = "orders-sa"
  payments_sa                          = "payments-sa"
  shipments_sa                         = "shipments-sa"
  customers_sa                         = "customers-sa"

  depends_on = [
    module.vpc,
    module.iam
  ]
}

provider "kubernetes" {
  host                   = module.eks.eks_cluster_endpoint
  cluster_ca_certificate = base64decode(module.eks.eks_cluster_ca_cert)

  exec {
    api_version = "client.authentication.k8s.io/v1beta1"
    args        = ["eks", "get-token", "--cluster-name", module.eks.eks_cluster_id]
    command     = "aws"
  }
}

provider "helm" {
  alias = "primary"
  kubernetes {
    host                   = module.eks.eks_cluster_endpoint
    cluster_ca_certificate = base64decode(module.eks.eks_cluster_ca_cert)

    exec {
      api_version = "client.authentication.k8s.io/v1beta1"
      args        = ["eks", "get-token", "--cluster-name", module.eks.eks_cluster_id]
      command     = "aws"
    }
  }
}

module "eks-lb-controller" {
  providers = {
    helm = helm.primary
  }
  source       = "./modules/eksalb"
  eks_oidc_url = module.eks.eks_oidc_url
  eks_oidc_arn = module.eks.eks_oidc_arn
  eks_id       = module.eks.eks_cluster_id
  eks_endpoint = module.eks.eks_cluster_endpoint
  eks_ca_cert  = module.eks.eks_cluster_ca_cert
  eks_vpc_id   = module.eks.eks_vpc_id

  depends_on = [
    module.eks
  ]
}

module "ddb_orders" {
  source     = "./modules/ddb"
  project_id = var.project_id
  table_name = "orders"
}

module "random_payments_aurora_password" {
  source = "./modules/utils"
}

module "aurora_payments" {
  source               = "./modules/aurora"
  cluster_identifier   = "payments-cluster"
  database_name        = "payments"
  availability_zones   = [format("%sa", var.aws_region), format("%sb", var.aws_region)]
  db_main_password     = module.random_payments_aurora_password.random_password
  db_subnet_group_name = module.vpc.db_subnet_group_name
  db_security_group    = module.vpc.db_security_group

  depends_on = [
    module.random_payments_aurora_password
  ]
}

module "secrets_manager_payments_db" {
  source           = "./modules/secretsmanager"
  secret_name      = "aurora-main-password"
  endpoint         = module.aurora_payments.endpoint
  port             = module.aurora_payments.port
  database         = "payments"
  engine           = "aurora-mysql"
  main_username    = module.aurora_payments.main_username
  db_main_password = module.random_payments_aurora_password.random_password

  depends_on = [
    module.aurora_payments
  ]
}

module "random_shipments_rds_password" {
  source = "./modules/utils"
}

module "rds_shipments" {
  source               = "./modules/rds"
  instance_identifier  = "shipments-instance"
  database_name        = "shipments"
  db_main_password     = module.random_shipments_rds_password.random_password
  db_subnet_group_name = module.vpc.db_subnet_group_name
  db_security_group    = module.vpc.db_security_group

  depends_on = [
    module.random_shipments_rds_password
  ]
}

module "secrets_manager_shipments_db" {
  source           = "./modules/secretsmanager"
  secret_name      = "rds-main-password"
  endpoint         = module.rds_shipments.endpoint
  port             = module.rds_shipments.port
  database         = "shipments"
  engine           = "mysql"
  main_username    = module.rds_shipments.main_username
  db_main_password = module.random_shipments_rds_password.random_password

  depends_on = [
    module.rds_shipments
  ]
}

module "random_customers_docdb_password" {
  source = "./modules/utils"
}

module "documentdb_customers" {
  source               = "./modules/documentdb"
  cluster_identifier   = "customers-cluster"
  instance_identifier  = "customers"
  db_main_password     = module.random_customers_docdb_password.random_password
  db_subnet_group_name = module.vpc.doc_db_subnet_group_name
  db_security_group    = module.vpc.db_security_group

  depends_on = [
    module.random_customers_docdb_password
  ]
}

module "secrets_manager_customers_db" {
  source           = "./modules/secretsmanager"
  secret_name      = "docdb-main-password"
  endpoint         = module.documentdb_customers.endpoint
  port             = module.documentdb_customers.port
  database         = "customers"
  engine           = "docdb"
  main_username    = module.documentdb_customers.main_username
  db_main_password = module.random_customers_docdb_password.random_password

  depends_on = [
    module.documentdb_customers
  ]
}

module "ecr_orders" {
  source    = "./modules/ecr"
  repo_name = "orders"
}

module "ecr_payments" {
  source    = "./modules/ecr"
  repo_name = "payments"
}

module "ecr_shipments" {
  source    = "./modules/ecr"
  repo_name = "shipments"
}

module "ecr_customers" {
  source    = "./modules/ecr"
  repo_name = "customers"
}

module "lambda_provision_db" {
  source                   = "./modules/lambda"
  project_id               = var.project_id
  function_name            = "db-provisioner"
  runtime                  = "python3.9"
  lambda_exec_role         = module.iam.lambda_exec_role
  private_subnets          = module.vpc.private_app_subnet
  lambda_sg                = module.vpc.lambda_security_group
  lambda_filename          = "db-provisioner-lambda.zip"
  ddb_table_name           = module.ddb_orders.ddb_table_name
  sm_payments_secret_name  = module.secrets_manager_payments_db.sm_secret_name
  sm_shipments_secret_name = module.secrets_manager_shipments_db.sm_secret_name

  depends_on = [
    module.vpc,
    module.iam,
    module.ddb_orders,
    module.secrets_manager_payments_db,
    module.secrets_manager_shipments_db
  ]
}
