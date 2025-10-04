variable "ami_id" {
    type = string
    default = "ami-09c813fb71547fc4f"
    description = "AMI id of the ec2 instance"
}

variable "instance_type"{
    type = string
    default = "t2.micro"
    description = "instance size"

    validation {
    condition     = contains(["t2.micro","t2.small","t2.medium"], var.instance_type)
    error_message = "valid values are 't2.micro,t2.small,t2.medium'"
  }
}


#mandatory to provide
variable "sg_ids" {
    type = list
   # default =  ["mongodb" , "redis"]
}

variable "tags" {
    type = map
}