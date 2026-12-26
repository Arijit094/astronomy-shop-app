terraform {
  backend "s3" {
    bucket       = "astronomy-shop-tfstate-arijit094"
    key          = "eks/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}