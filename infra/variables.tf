variable "goldenpath_org" {
  type = string
}


variable "goldenpath_repo" {
  description = "GitHub repo name hosting Golden Path modules and workflows"
  type        = string
  default     = "goldenpath"
}
variable "goldenpath_version" {
  type    = string
  default = "v0.3.7"
}

variable "project_id" {
  type = string
}

variable "region" {
  type    = string
  default = "us-central1"
}

variable "service_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "image_tag" {
  type    = string
  default = "bootstrap"
}

variable "artifact_registry_repo" {
  type = string
  
}

variable "zero_cost" {
  type    = bool
  default = true
}

variable "container_port" {
  type = number
}

variable "health_check_path" {
  type = string
}
# ── Cloud SQL (generated) ─────────────────────────────────────────────────────
variable "db_version" {
  type    = string
  default = "POSTGRES_16"
}

variable "db_tier" {
  type    = string
  default = "db-f1-micro"
}

variable "db_high_availability" {
  type    = bool
  default = true
}

variable "db_ip_mode" {
  type    = string
  default = "public"
}

variable "db_name" {
  type    = string
  default = "golden_path_db"
}

variable "db_deletion_protection" {
  type    = bool
  default = true
}
