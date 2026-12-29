
output "resource_group_name" {
description = "created Resource Group name"
value = aws_resourcegroups_group.rgname.name
}
output "resource_group_arn" {
description = "created Resource Group ARN"
value = aws_resourcegroups_group.rgname.arn
}



