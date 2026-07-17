# 1. IAM Role Create karna
resource "aws_iam_role" "developer_role" {
  name = "project-2-dev-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })
}

# 2. Isko FULL Admin access dena (Yeh "Bad Practice" hai, jo hume dikhani hai)
resource "aws_iam_role_policy_attachment" "admin_attach" {
  role       = aws_iam_role.developer_role.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

# 3. IAM Access Analyzer setup karna (pure account ke liye)
resource "aws_accessanalyzer_analyzer" "project_analyzer" {
  analyzer_name = "project-2-iam-analyzer"
  type          = "ACCOUNT"
}