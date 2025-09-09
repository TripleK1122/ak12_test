variable "name" {
  description = "Name of the ECR repository"
  type        = string
  default     = "test"
}

variable "max_images" {
  description = "How many images to keep in lifecycle policy"
  type        = number
  default     = 10
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "scan_on_push" {
  description = "Enable image scanning on push"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags to apply to the repository"
  type        = map(string)
  default     = {}
}

variable "environment" {
  description = "Deployment environment (e.g. dev, staging, prod)" # +
  type        = string
  default     = ""
}

variable "project" {
  description = "Project name" # + 
  type        = string
  default     = "ak12"
}


variable "team" {
  description = "Team or department name"
  type        = string
  default     = ""
}
variable "cost_center" {
  description = "Billing cost center" # +
  type        = string
  default     = ""
}

variable "created_by" {
  description = "Who or what created the resource"
  type        = string
  default     = "terraform"
}
