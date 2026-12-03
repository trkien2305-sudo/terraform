terraform {
  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }
}

provider "github" {
   token = var.github_token
   owner = "trkien2305-sudo"
}
variable "github_token"{
    type        = string
    sensitive   = true
}
variable "repo_name"{
    type = list(string)
    default = [
        "repo-01",
        "repo-02",
        "repo-03",
        "repo-04",
        "repo-05",
        "repo-06",
        "repo-07",
        "repo-08",
        "repo-09",
        "repo-10",
    ]
}

resource "github_repository" "repos"{
    for_each = toset(var.repo_name)


    name        = each.value
    description = "Repository ${each.value} duoc tao tu dong bang terraform"
    visibility  = "private"
    auto_init   = true
}
