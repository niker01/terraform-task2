resource "aws_key_pair" "keypair" {
  key_name   = "cmtr-xpj56jfp-keypair"
  public_key = var.ssh_key

  tags = {
    Project = "epam-tf-lab"
    ID      = "cmtr-xpj56jfp"
  }
}