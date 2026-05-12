terraform {
  backend "s3" {
    bucket  = "tf-state-ai-architecture-analyzer"
    key     = "v1/eks/dev/terraform.tfstate"
    region  = "us-east-2"
  }
}

# IMPORTANTE: Para trocar de ambiente, reconfigure o backend:
# terraform init -reconfigure -backend-config="key=v1/eks/dev/terraform.tfstate"
# terraform init -reconfigure -backend-config="key=v1/eks/homologation/terraform.tfstate"
# terraform init -reconfigure -backend-config="key=v1/eks/production/terraform.tfstate"