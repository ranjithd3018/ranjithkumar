#output "resource_groups" {
#value = {
#for key, group in module.resource_groups :
#key => {
#name = group.resource_group_name
#arn = group.resourcegroup_arn
#}
#}
#}
