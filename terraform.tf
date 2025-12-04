# Creates the vulnerable instance that will trigger the Hyperion policies
resource "aws_instance" "vulnerable" {
  ami                         = "${data.aws_ami.ubuntu.id}"
  instance_type               = var.vulnerable_instance_type
  subnet_id                   = aws_subnet.public-subnet.id
  vpc_security_group_ids      = [aws_security_group.vulnerable_sg.id]
  associate_public_ip_address = true
  iam_instance_profile        = aws_iam_instance_profile.demo-insecure-profile-eu2.name
  key_name                    = "pc-national-bank-ssh-${var.global_random_var}"
  tags = {
    Name                 = "Sales and Trading ${var.global_random_var}"
    git_commit           = "c48e6f6ebc7e10279e84a148d48dd9be141b7a82"
    git_file             = "systestlib/terraform/lib/terraform_scripts/aws/sa-demo-pcs/sa-demo-pcs.tf"
    git_last_modified_at = "2024-08-08 11:24:58"
    git_last_modified_by = "anmagarwal@paloaltonetworks.com"
    git_modifiers        = "anmagarwal"
    git_org              = "prismacloud"
    git_repo             = "automation/systemtest"
    yor_name             = "vulnerable1008"
    yor_trace            = "7faeb9a1-bba4-4181-9599-f326674c5db1"
  }
  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "optional"
  }
  depends_on = [aws_vpc.demo-foundations-vpc]
  root_block_device {
    volume_size           = 40    # Change this to your desired root volume size (in GiB)
    volume_type           = "gp3" # Change this to your desired root volume type (gp2, gp3, io1, io2, etc.)
    delete_on_termination = true
    encrypted             = true
  }
}
