resource "aws_instance" "this" {
  ami                    = "ami-08abeca95324c9c91" # Amazon Linux 2023 (Mumbai)
  instance_type          = "t2.micro"
  subnet_id              = element(var.public_subnet_ids, 0) # First public subnet
  vpc_security_group_ids = [var.ec2_sg_id]
  key_name               = aws_key_pair.this.key_name

 user_data = <<-EOF
              #!/bin/bash
              dnf update -y

              # Install Java 17 (Amazon Corretto)
              dnf install -y java-17-amazon-corretto

              # Install MySQL Server (MariaDB 10.5)
              dnf install -y mariadb105-server
              systemctl enable mariadb
              systemctl start mariadb

              # ✅ Set DB_SECRET_NAME permanently
              echo "DB_SECRET_NAME=${var.project_name}-db-credentials" >> /etc/environment
              echo "export DB_SECRET_NAME=${var.project_name}-db-credentials" >> /etc/profile
              EOF

            
            

  tags = {
    Name = "${var.project_name}-ec2"
  }
}
