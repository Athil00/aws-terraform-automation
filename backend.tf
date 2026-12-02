
terraform {
  backend "s3" {
    bucket       = "710280692093-terraform-remote-state"
    key          = "terraform-automation/dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
