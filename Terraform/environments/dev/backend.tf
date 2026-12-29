terraform {
backend "s3" {
bucket = "statefilebucket-994116601977-ap-south-1-an"
key = "resource-groups/dev/terraform.tfstate"
region ="ap-south-1"
}
}
