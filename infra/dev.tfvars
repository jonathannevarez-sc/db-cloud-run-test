goldenpath_repo      = "goldenpath"
goldenpath_org       = "jonathannevarez-sc"
goldenpath_version   = "v0.3.7"
project_id           = "gcp-sanbox-learning"
region               = "us-central1"
service_name         = "db-cloud-run-test"
environment          = "dev"
artifact_registry_repo = "shop-services"
zero_cost            = true
container_port       = 8000
health_check_path    = "/api/health"
# Cloud SQL (generated)
db_version             = "POSTGRES_16"
db_tier                = "db-f1-micro"
db_high_availability   = true
db_ip_mode             = "public"
db_name                = "golden_path_db"
db_deletion_protection = true
