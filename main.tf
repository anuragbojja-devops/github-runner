resource "aws_instance" "github" {
  ami = local.ami_id
  instance_type = "t3.small"
  vpc_security_group_ids = [ aws_security_group.github.id ]
  subnet_id = "subnet-0d667c040add6be29"
  user_data = file("./runner.sh")
  root_block_device {
    volume_size = 50
    volume_type = "gp3"
  }
  tags = merge(
    local.common_tags,
    {
        Name = "${local.common_name}-github"
    }
  )
}


# resource "aws_route53_record" "github" {
#   zone_id = local.zone_id
#   name    = "github-action.anuragaws.shop"
#   type    = "A"
#   ttl     = 1
#   records = [aws_instance.jenkins.public_ip]
#   allow_overwrite = true
# }

