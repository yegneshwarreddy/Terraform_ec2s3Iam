module "ec2" {
  source         = "./ec2"
  instance_type  = var.instance_type
  key_name       = var.key_name
}

module "s3" {
  source = "./s3"
}

module "lambda" {
  source = "./lambda"
}
