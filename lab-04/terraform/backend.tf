# State lives in HCP Terraform; org and workspace come from the env (TF_CLOUD_ORGANIZATION, TF_WORKSPACE).
terraform {
  cloud {}
}
