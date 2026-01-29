terraform{
 required_providers{
  aws={
   source="hashicorp/aws"
   version="~>6.28.0"
  }
 }
 backend "s3" {
  bucket="my-s3-satae-jan-2026" 
  key="dev/statefile"
  region="ap-south-1"
 }
 required_version = "~>v1.15.0"
}

