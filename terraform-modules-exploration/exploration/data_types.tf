variable "example_string" {
  type    = string
  default = "prod-east"
}

variable "example_number" {
  type    = number
  default = 2
}

variable "example_bool" {
  type    = bool
  default = true
}

variable "example_list_of_strings" {
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "example_set_of_strings" {
  type    = set(string)
  default = ["jenkins", "monitoring"]
}

variable "example_map_of_strings" {
  type = map(string)
  default = {
    env  = "dev"
    team = "platform"
  }
}

variable "example_object" {
  type = object({
    name    = string
    count   = number
    enabled = optional(bool, true)
  })
  default = {
    name  = "worker"
    count = 1
  }
}

variable "example_tuple" {
  type    = tuple([string, number, bool])
  default = ["web", 80, true]
}
