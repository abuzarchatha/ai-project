terraform {
  backend "s3" {
    bucket       = "my-terraform-state-bucket-zari" # confirmed bucket
    key          = "envs/dev/terraform.tfstate"     # environment specific
    region       = "us-east-1"                      # confirmed region
    use_lockfile = true                             # replaces deprecated dynamodb_table
  }
}
