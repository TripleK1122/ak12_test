resource "aws_ecr_repository" "main" { # create the resouce, this- it's local name (you can use anything, but for convention better use "this")
  name = var.name                      # name of repo take from variables

  image_tag_mutability = "MUTABLE"  # we can change tags. (mutable meen -- you can change tags)
  image_scanning_configuration {    # turn on or off scan after push ( scan vulnerability)
    scan_on_push = var.scan_on_push # control with variables true/or false. ??
  }

  tags = var.tags # uses tags to resources
}

resource "aws_ecr_lifecycle_policy" "main" { # create the lifecycle policy for this repo
  repository = aws_ecr_repository.main.name  # attache this policy to repository

  policy = jsonencode({ # use this policy like json file, for write via HCL, and after terraform convert it to json.
    rules = [
      {
        rulePriority = 1 # rule is number 1 and this is priority for our policy.
        description  = "Keep last 10 images"
        selection = {
          tagStatus   = "any"                # rule come with any image ( with tag or without)
          countType   = "imageCountMoreThan" # select all images if there are more and were at the start.
          countNumber = var.max_images       # number gives from variables 
        }
        action = {
          type = "expire" # ----> delete old images
        }
      }
    ]
  })
}
