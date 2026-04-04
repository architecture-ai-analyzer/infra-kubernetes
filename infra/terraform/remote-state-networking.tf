data "terraform_remote_state" "networking" {
  backend = "s3"

  config = {
    bucket = "tf-state-ai-arch-analyzer"
    key    = "v1/networking/dev/terraform.tfstate"
    region = "us-east-2"
  }
}