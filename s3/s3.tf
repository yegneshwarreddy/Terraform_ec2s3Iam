resource "random_id" "bucket_id" {
  byte_length = 4
}

resource "aws_s3_bucket" "free_bucket" {
  bucket = "free-tier-bucket-${random_id.bucket_id.hex}"

  tags = {
    Name = "FreeTier-S3"
  }
}

output "bucket_name" {
  value = aws_s3_bucket.free_bucket.bucket
}
