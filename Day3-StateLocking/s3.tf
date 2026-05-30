resource "aws_s3_bucket" "terraweek" {
  bucket = "terraweek-state-sahil"
  tags = {
    Name = "My bucket"
    Environment = "Dev"
  }
}

resource "aws_s3_bucket_versioning" "terraweek-versioning" {
  bucket = aws_s3_bucket.terraweek.id
  versioning_configuration {
    status = "Enabled"
  }
}