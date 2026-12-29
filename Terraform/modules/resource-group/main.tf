resource "aws_resourcegroups_group" "rgname" {
name = var.name
description = var.description
resource_query {
query = <<JSON
{
"ResourceTypeFilters": ${jsonencode(var.resource_type_filters)},
"TagFilters": [
  ${join(",", [for key, value in var.resource_tags : jsonencode({
    "Key": key,
    "Values": [value]
})])}
]
}
JSON
}
tags = merge(
var.common_tags,
{
Name = var.name
}
)
}





