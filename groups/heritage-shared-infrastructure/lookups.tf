module "cdp_subnet_lookup" {
  source = "git@github.com:companieshouse/terraform-modules//aws/subnet-lookup?ref=tags/1.0.464"

  providers = {
    aws = aws.cdp
  }

  count = length(local.cdp_subnet_lookups)

  subnet_pattern = local.cdp_subnet_lookups[count.index].subnet_pattern
  vpc_pattern    = local.cdp_subnet_lookups[count.index].vpc_pattern
}
