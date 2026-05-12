data "terraform_remote_state" "networking" {
  backend = "s3"

  config = {
    bucket = "tf-state-ai-architecture-analyzer"
    key    = "v1/networking/dev/terraform.tfstate"
    region = "us-east-2"
  }
}