variable "name" { 
description = "AWS Resource Group Name"
type = string
}

variable "description" {
description = "AWS Resource Group description"
type = string
}

variable "resource_type_filters" {
description = "AWS Resource types included in the Group"
type = list(string)
default = ["AWS::Allsupported"]
}

variable "resource_tags" {
description = "Tags used to identify group members"
type = map(string)
validation {
condition = length(var.resource_tags) > 0
error_message = "At least one resource selection tag is required."
}
}

variable "common_tags" {
description = "Tags applied to the Resource Group"
type = map(string)
default = {}
}


