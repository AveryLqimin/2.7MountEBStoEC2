
# EC2 Instance
resource "aws_instance" "avery_ec2" {
  ami           = "ami-00ca32bbc84273381"
  instance_type = "t2.micro"

  subnet_id                  = "subnet-0ba1e207319e717cd"
  associate_public_ip_address = true

  tags = {
    Name = "averyEC2-assignment2.7"
  }
}

# Creation of EBS Volume
resource "aws_ebs_volume" "avery_ebs" {
  availability_zone = aws_instance.avery_ec2.availability_zone
  size              = 1

  tags = {
    Name = "averyEBS-assignment2.7"
  }
}

# Attach the EBS volume to the EC2
resource "aws_volume_attachment" "avery_attach" {
  device_name = "/dev/sdh" 
  volume_id   = aws_ebs_volume.avery_ebs.id
  instance_id = aws_instance.avery_ec2.id
}
