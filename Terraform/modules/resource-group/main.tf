resource "aws_resource_group" "rgname" {
name = var.name
description = var.description
<<<<<<< HEAD

=======
>>>>>>> 1594dbda797287c4c98bcda6f7f06edecccb9b7a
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
<<<<<<< HEAD
=======
}
JSON
}
tags = merge(
var.common_tags,
{
Name = var.name
}
)
>>>>>>> 1594dbda797287c4c98bcda6f7f06edecccb9b7a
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