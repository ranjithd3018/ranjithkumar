variable "aws_region" {
description = "AWS deployment region"
type = string
}
variable "environment" {
description = "AWS deployment environment"
type = string
validation {
condition = contains(
["dev", "qa", "stage","prod"],
var.environment
)
error_message = "Invalid environment."
}
}

variable "project" {
description = "AWS Project name"
type = string
}

variable "owner" {
description = "Resource owner"
type = string
}

variable "resource_groups" {
description = "RG to create"
type = map(object({
description = string
resource_type_filters = list(string)
resource_tags = map(string)
}))
}


