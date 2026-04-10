resource "aws_s3_bucket" "app_backup_bucket" {
    bucket = "app_backup_bucket"

    lifecycle {
        prevent_destroy = true
    }

    tags = {
        Name = "app-backup-bucket"
        Owner = "Thecapstone Mogbolu"
    }
}

resource "aws_s3_bucket_versioning" "enabled" {
    bucket = aws_s3_bucket.app_backup_bucket.id

    versioning_configuration {
        status = "Enabled"
    }
}

output "s3_bucket_arn" {
    value = aws_s3_bucket.app_backup_bucket.s3_bucket_arn
    description = "The ARN of the s3 bucket"
}