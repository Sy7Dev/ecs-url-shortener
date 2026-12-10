variable "region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "eu-west-2"
}

variable "project" {
  description = "Name prefix for resources"
  type        = string
  default     = "ecs-url-shortener"
}

variable "image_tag" {
  description = "Image tag used by the initial task definitions (CI deploys newer ones)"
  type        = string
  default     = "initial"
}
