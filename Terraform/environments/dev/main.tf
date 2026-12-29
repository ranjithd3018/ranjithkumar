terraform {
required_version = ">= 1.5.0"

required_providers {
aws = {
source = "hashicorp/aws"
version = "~> 5.0"
}
}
}


provider "aws" {
region = var.aws_region

default_tags {
tags = local.common_tags
}
}

locals {
common_tags = {
Environment = var.environment
Project = var.project
ManagedBy = "Terraform"
Owner = var.owner
}
}
module "resouce_groups" {
source = "../../modules/resource-groups"

for_each = var.resource_groups
name = "${var.project}-${var.environment}-${each.key}"
description = each.value.description
resource_type_filters = each.value.resource_type_filters

resource_tags = merge(
{
Environment = var.environment
Project = var.project
},
each.value.resource_tags
)
common_tags = local.common_tags
}




