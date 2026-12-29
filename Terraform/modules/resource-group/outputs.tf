
output "resource_group_name" {
description = "created Resource Group name"
value = aws_resoucegroups_group.rg.name
}
output "resource_group_arn" {
description = "created Resource Group ARN"
value = aws_resoucegroups_group.rg.arn
}



