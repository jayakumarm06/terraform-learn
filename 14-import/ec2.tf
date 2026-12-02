resource "aws_instance" "web" {
  ami                    = "ami-0055977a6e828a4f4"
  instance_type          = "t3.micro"
  vpc_security_group_ids = ["sg-0b441609c20586228"]

  tags = {
    "Name" : "web-server"
  }
}
