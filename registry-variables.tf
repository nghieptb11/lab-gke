variable "format" {
  description = "The format of the repository. Supported formats include: DOCKER, MAVEN, NPM, PYTHON, and APT."
  type        = string
  default     = "DOCKER"
}

variable "repository_id" {
  description = "The ID of the repository, which must be unique within the project and location."
  type        = string
}

variable "description" {
  description = "A description of the repository."
  type        = string
  default     = "A description of the repository."
}