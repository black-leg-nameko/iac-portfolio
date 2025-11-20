provider "aws" {
    region = "ap-northeast-1"
}

resource "aws_s3_bucket" "static" {
    bucket = "blackleg-static-site-example"
    acl = "public read"

    website {
        index_document = "index.html"
    }
}

resource "aws_s3_bucket_policy" "allow_public" {
    bucket = aws_s3_bucket.static.id
    policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
            {
                Effect = "Allow"
                Principal = "*"
                Action = "s3:GetObject"
                Resource = "${aws_s3_bucket.static.arn}/*"
            }
        ]
    })
}

output "website_endpoint" {
    value = aws_s3_bucket.static.website_endpoint
}
