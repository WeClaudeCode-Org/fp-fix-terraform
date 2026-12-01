# A shared bucket module, used by both roots (envs/dev and envs/prod).
# Planted: no public access block, no access logging. Versioning is off unless a root asks for it.
variable "name" {
  type = string
}

# Off by default. A root turns versioning on for its own bucket with `versioning = true`: no change to this module.
variable "versioning" {
  type    = bool
  default = false
}

resource "aws_s3_bucket" "this" {
  bucket = var.name
}

resource "aws_s3_bucket_versioning" "this" {
  bucket = aws_s3_bucket.this.id

  versioning_configuration {
    status = var.versioning ? "Enabled" : "Suspended"
  }
}

output "arn" {
  value = aws_s3_bucket.this.arn
}
