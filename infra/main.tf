provider "google" {
  project = var.project_id
  region  = var.region
}

module "identity" {
  source = "git::https://github.com/jonathannevarez-sc/goldenpath.git//modules/service-identity?ref=v0.3.7"

  project_id   = var.project_id
  service_name = var.service_name
  environment  = var.environment
}

module "secrets" {
  source = "git::https://github.com/jonathannevarez-sc/goldenpath.git//modules/secrets?ref=v0.3.7"

  project_id   = var.project_id
  service_name = var.service_name
  environment  = var.environment
  secret_ids   = ["app-config"]

  accessor_members = [module.identity.member]
}

module "cloud_run" {
  source = "git::https://github.com/jonathannevarez-sc/goldenpath.git//modules/cloud-run?ref=v0.3.7"

  project_id                      = var.project_id
  region                          = var.region
  service_name                    = var.service_name
  environment                     = var.environment
  artifact_registry_repository_id = var.artifact_registry_repo
  image_name                      = var.service_name
  image_tag                       = var.image_tag
  service_account_email           = module.identity.email
  allow_unauthenticated           = var.environment == "dev"
  zero_cost                       = var.zero_cost
  port                            = var.container_port
  health_check_path               = var.health_check_path

  env = {
    SERVICE_NAME = var.service_name
    ENVIRONMENT  = var.environment
    INSTANCE_CONNECTION_NAME = module.cloud_sql.instance_connection_name
    DB_NAME                  = module.cloud_sql.database
    DB_IAM_USER              = module.cloud_sql.iam_user
    DB_IP_TYPE               = "public"
  }

  secret_env = {
    APP_CONFIG = module.secrets.secret_resource_names["app-config"]
  }
}

module "observability" {
  source = "git::https://github.com/jonathannevarez-sc/goldenpath.git//modules/observability?ref=v0.3.7"

  project_id             = var.project_id
  service_name           = var.service_name
  environment            = var.environment
  cloud_run_service_name = module.cloud_run.name
}