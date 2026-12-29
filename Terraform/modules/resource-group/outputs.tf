
output "resource_group_name" {
description = "created Resource Group name"
value = aws_resource_group.rg.name
}
output "resource_group_arn" {
description = "created Resource Group ARN"
value = aws_resource_group.rg.arn
}



