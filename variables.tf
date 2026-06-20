variable "aws_vpc" {
  type = object({
    name       = string
    cidr_block = string
  })
}

variable "pub_subnet" {
  type = list(object({
    name                    = string
    cidr_block              = string
    availability_zone       = string
    map_public_ip_on_launch = bool
  }))
}

variable "private_sub" {
  type = list(object({
    name                    = string
    cidr_block              = string
    availability_zone       = string
    map_public_ip_on_launch = bool
  }))
}

variable "sg" {
  type = object({
    name = string
  })
}
variable "ingress_rule" {
  type = list(object({
    name        = string
    from_port   = number
    to_port     = number
    ip_protocol = string
    cidr_ipv4   = string
  }))
}

variable "key_pair" {
  type = object({
    key_name   = string
    public_key = optional(string, "~/ssh/id_ed5519.pub")
  })
}