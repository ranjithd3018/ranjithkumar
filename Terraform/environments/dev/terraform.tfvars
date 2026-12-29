aws_region = "ap-south-1"
environment = "dev"
project = "enterprise-app"
owner - "cloud-infra"

resource_groups = {
compute = {
description = "development compute resources"
resource_type_filters = [
"AWS::EC2::Instance"
]
resource_tags = {
component = "compute"
}
}
storage = {
description = "development storage resources"
resource_type_filters = [
"AWS::S3::Bucket"
]
resource_tags = {
component = "storage"
}
}
database = {
description = "development DB resources"
resource_type_filters = [
"AWS::RDS::DBInstance"
]
resource_tags = {
component = "database"
}
}
}
