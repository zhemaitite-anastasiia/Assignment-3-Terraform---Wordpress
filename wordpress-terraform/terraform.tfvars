project_name = "wordpress"

vpc_cidr = "10.0.0.0/16"

public_subnet_cidrs = [
  "10.0.1.0/24",
  "10.0.2.0/24",
  "10.0.3.0/24"
]

private_subnet_cidrs = [
  "10.0.11.0/24",
  "10.0.12.0/24",
  "10.0.13.0/24"
]

availability_zones = [
  "us-east-1a",
  "us-east-1b",
  "us-east-1c"
]

ingress_ports = [22, 80, 443]

allowed_ssh_cidr = ["0.0.0.0/0"]

ami_id        = "ami-0c1fe732b5494dc14"   
instance_type = "t3.micro"
key_name      = "ssh-key1"


