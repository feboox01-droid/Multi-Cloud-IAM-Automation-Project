# 1. IAM Role (Jo hum monitor karenge)
resource "aws_iam_role" "developer_role" {
  name = "project-2-dev-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
    }]
  })
}

# Admin access hatane ke baad ye "Least Privilege" policy lagao
resource "aws_iam_role_policy" "least_privilege_policy" {
  name = "project-2-tight-policy"
  role = aws_iam_role.developer_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = ["s3:ListAllMyBuckets", "s3:GetBucketLocation"]
        Effect   = "Allow"
        Resource = "*"
      }
    ]
  })
}

# 3. Access Analyzer
resource "aws_accessanalyzer_analyzer" "project_analyzer" {
  analyzer_name = "project-2-iam-analyzer"
  type          = "ACCOUNT"
}

# 4. S3 Bucket for Logs
resource "random_id" "suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "trail_logs" {
  bucket        = "my-security-project-trail-logs-${random_id.suffix.hex}"
  force_destroy = true
}

# 5. CloudTrail
resource "aws_cloudtrail" "iam_trail" {
  name                          = "iam-activity-trail"
  s3_bucket_name                = aws_s3_bucket.trail_logs.id
  include_global_service_events = true
  is_multi_region_trail         = true
  enable_logging                = true
}

# 6. S3 Bucket Policy for CloudTrail
resource "aws_s3_bucket_policy" "trail_policy" {
  bucket = aws_s3_bucket.trail_logs.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "AWSCloudTrailAclCheck"
        Effect = "Allow"
        Principal = { Service = "cloudtrail.amazonaws.com" }
        Action   = "s3:GetBucketAcl"
        Resource = "${aws_s3_bucket.trail_logs.arn}"
      },
      {
        Sid    = "AWSCloudTrailWrite"
        Effect = "Allow"
        Principal = { Service = "cloudtrail.amazonaws.com" }
        Action   = "s3:PutObject"
        Resource = "${aws_s3_bucket.trail_logs.arn}/AWSLogs/*"
        Condition = {
          StringEquals = { "s3:x-amz-acl" = "bucket-owner-full-control" }
        }
      }
    ]
  })
}