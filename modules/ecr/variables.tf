variable "name" {
  description = "Emri i repository-t ne ECR"
  type        = string
}

variable "image_tag_mutability" {
  type    = string
  default = "IMMUTABLE"

  validation {
    condition     = contains(["MUTABLE", "IMMUTABLE"], var.image_tag_mutability)
    error_message = "Vlera duhet te jete MUTABLE ose IMMUTABLE."
  }
}

variable "scan_on_push" {
  type    = bool
  default = true
}

variable "kms_key_arn" {
  type    = string
  default = null
}

variable "max_image_count" {
  type    = number
  default = 30
}

variable "tags" {
  description = "Tags per resurset"
  type        = map(string)
  default     = {}
}