resource aws_s3_bucket harishbucketprod {
  bucket = "harishbucketprod" 
}

resource "aws_s3_bucket_versioning" "harishbucketprod_versioning" {
  bucket = aws_s3_bucket.harishbucketprod.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_lifecycle_configuration" "harishbucketprod_lifecycle" {
  bucket = aws_s3_bucket.harishbucketprod.id
  rule {
    id     = "Delete old versions"
    status = "Enabled"
    expiration {
      days = 30
    }
  }

}


resource "aws_s3_bucket_server_side_encryption_configuration" "harishbucketprod_encryption" {
  bucket = aws_s3_bucket.harishbucketprod.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}