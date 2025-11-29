variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnets" {
  description = "List of public subnet CIDRs"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnets" {
  description = "List of private subnet CIDRs"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro" # Free-tier default per project requirement
}

variable "key_name" {
  description = "SSH key pair name to attach to instances"
  type        = string
  default     = "terraform-key"
}

variable "my_ip" {
  description = "Your public IP in CIDR notation (e.g. 203.0.113.11/32). Used to restrict SSH access. REQUIRED."
  type        = string
  default     = "72.255.7.156/32"

  validation {
    # Ensure non-empty and contains a slash (CIDR format). Using regexall to check substring presence.
    condition     = length(trimspace(var.my_ip)) > 0 && length(regexall("/", var.my_ip)) > 0
    error_message = "Please set var.my_ip to your PUBLIC IP in CIDR notation (e.g. 203.0.113.11/32). This restricts SSH access."
  }
}

variable "enable_public_ip" {
  description = "Whether to associate a public IP on the EC2 instance"
  type        = bool
  default     = true
}
