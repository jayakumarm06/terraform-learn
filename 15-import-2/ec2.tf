
resource "aws_instance" "web" {
  ami                    = "ami-0055977a6e828a4f4"
  instance_type          = "t3.micro"
  vpc_security_group_ids = ["sg-0b441609c20586228"]

  tags = {
    Name = "web-server-01"
  }

  root_block_device {
    delete_on_termination = true

    encrypted  = false
    iops       = 3000
    kms_key_id = ""
    tags       = {}
    tags_all   = {}
    throughput = 125

    volume_size = 20
    volume_type = "gp3"
  }
}
