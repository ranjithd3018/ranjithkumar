resource "aws_resourcegroups_group" "rgname" {
name = var.name
description = var.description

resource_query {
query = jsonencode({
ResourceTypeFilters = var.resource_type_filters

TagFilters = [
for key, value in var.resource_tags : {
Key = key
values = [value]
}
]
})
}
tags = merge(
var.common_tags,
{
Name = var.name
}
)
}





