provider "aws" {
  alias  = "cdp"
  region = "eu-west-2"
  assume_role {
    role_arn = "arn:aws:iam::${local.account_ids["cdp-${var.environment}"]}:role/${data.aws_caller_identity.current.account_id}-terraform-lookup"
  }
}
