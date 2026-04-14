module "vpc" {
  source = "./modules/vpc"

  project_name = "startupco"

  vpc_cidr = "10.0.0.0/16"

  azs = ["us-east-1a", "us-east-1b"]

  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.10.0/24", "10.0.20.0/24"]
}

module "alb" {
  source = "./modules/alb"

  project_name = "startupco"

  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids

  alb_security_group_id = module.security_groups.alb_sg_id
}
module "security_groups" {
  source = "./modules/security_groups"

  project_name = "startupco"
  vpc_id       = module.vpc.vpc_id
}
module "ec2" {
  source = "./modules/ec2"

  project_name = "startupco"

  private_subnet_ids     = module.vpc.private_subnet_ids
  ec2_security_group_id  = module.security_groups.ec2_sg_id
  target_group_arn       = module.alb.target_group_arn

  ami_id = "ami-0ea87431b78a82070" 

  iam_instance_profile = module.iam.instance_profile_name
}

module "rds" {
  source = "./modules/rds"

  project_name = "startupco"

  private_subnet_ids    = module.vpc.private_subnet_ids
  rds_security_group_id = module.security_groups.rds_sg_id

  db_name     = "startupco"
  db_username = var.db_username
  db_password = var.db_password
}



module "s3" {
  source = "./modules/s3"

  project_name = "startupco"
}

module "cloudfront" {
  source = "./modules/cloudfront"

  project_name = "startupco"

  s3_bucket_domain_name = module.s3.bucket_regional_domain_name
}

resource "aws_s3_bucket_policy" "allow_cloudfront" {
  bucket = module.s3.bucket_id

  depends_on = [module.cloudfront]

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "cloudfront.amazonaws.com"
        }

        Action = "s3:GetObject"

        Resource = "${module.s3.bucket_arn}/*"

        Condition = {
          StringEquals = {
            "AWS:SourceArn" = module.cloudfront.cloudfront_arn
          }
        }
      }
    ]
  })
}
