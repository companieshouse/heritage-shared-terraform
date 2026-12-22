module "cdp_development_eu_west_2_lookups" {
  source = "git@github.com:companieshouse/terraform-modules//aws/subnet-lookup?ref=tags/1.0.464"

  providers = {
    aws = aws.cdp_development_eu_west_2
  }

  count = var.environment == "development" ? length(local.cdp_subnet_lookups) : 0

  subnet_pattern = local.cdp_subnet_lookups[count.index].subnet_pattern
  vpc_pattern    = local.cdp_subnet_lookups[count.index].vpc_pattern
}

module "cdp_staging_eu_west_2_lookups" {
  source = "git@github.com:companieshouse/terraform-modules//aws/subnet-lookup?ref=tags/1.0.464"

  providers = {
    aws = aws.cdp_staging_eu_west_2
  }

  count = var.environment == "staging" ? length(local.cdp_subnet_lookups) : 0

  subnet_pattern = local.cdp_subnet_lookups[count.index].subnet_pattern
  vpc_pattern    = local.cdp_subnet_lookups[count.index].vpc_pattern
}

module "cdp_live_eu_west_2_lookups" {
  source = "git@github.com:companieshouse/terraform-modules//aws/subnet-lookup?ref=tags/1.0.464"

  providers = {
    aws = aws.cdp_live_eu_west_2
  }

  count = var.environment == "live" ? length(local.cdp_subnet_lookups) : 0

  subnet_pattern = local.cdp_subnet_lookups[count.index].subnet_pattern
  vpc_pattern    = local.cdp_subnet_lookups[count.index].vpc_pattern
}
