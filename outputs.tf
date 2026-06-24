output "ec2_public_ip" {
  value = module.ec2.ec2_public_ip
}

output "s3_bucket_name" {
  value = module.s3.bucket_name
}

output "lambda_function_name" {
  value = module.lambda.lambda_name
}
