provider "aws" {
  region = var.region

    assume_role {
     role_arn     = "arn:aws:iam::305780340577:role/OrganizationAccountAccessRole"
     session_name = "zentime-session"
    }
}
