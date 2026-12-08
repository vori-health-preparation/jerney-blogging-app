terraform {
  backend "s3" {
    bucket       = "jerney-app-backend"
    key          = "jerney/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
