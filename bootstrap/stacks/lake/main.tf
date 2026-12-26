data "aws_caller_identity" "current_account" {}

resource "aws_s3_bucket" "storage_buckets" {
  for_each = toset(["data-storage", "query_results", "job-files"])

  bucket = "aws-data-platform-${data.aws_caller_identity.current_account.account_id}-${each.key}"

}

resource "aws_s3_bucket_public_access_block" "bucket_security" {
  for_each = aws_s3_bucket.storage_buckets # for each means like python loop 
  bucket   = each.value.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}