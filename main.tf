data "aws_vpc" "myexistingvpc" {
 default=true

}

resource "aws_s3_bucket" "my-s3-bucket"{
  bucket="my-s3-satae-jan-2026" 

}

data "aws_security_groups" "myexistingsg" {

 filter{
  name="group-name"
 values=["mysg"]

 }
 
  
}

data "aws_ami" "my-builtin-aws-ami-without-hardcoded" {
  most_recent=true
  owners=["099720109477"]
  filter {
    name="name"
    values= ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-20251212"]

  }
  
}

resource "aws_key_pair" "keypair-src"{
 key_name="my-keypair"
 public_key=file("~/.ssh/id_ed25519.pub")
}


resource "aws_instance" "myec2-src"{
 ami=data.aws_ami.my-builtin-aws-ami-without-hardcoded.id
 instance_type="t3.micro"
 key_name="aws_key_pair.keypair-src.key_name"
 associate_public_ip_address=true
 vpc_security_group_ids = [data.aws_security_groups.myexistingsg.id]
 tags={
  Name="myec2"

 }
 connection{
    type="ssh"
    user="ubuntu"
    private_key=file("~/.ssh/id_ed25519")
    host=aws_instance.myec2-src.public_ip

  }
  provisioner "remote-exec"{
   inline=["sudo apt update", 
          "sudo apt install nginx -u"] 
  }


}