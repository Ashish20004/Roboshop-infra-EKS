data "http" "my_public_ip_v4" {
  url = "https://ipv4.icanhazip.com"
}

output "my_ipv4_address" {
  value = chomp(data.http.my_public_ip_v4.response_body)
}


data "aws_ssm_parameter" "bastion_sg_id" {
    name = "/${var.project}/${var.environment}/bastion.sg_id"
}

data "aws_ssm_parameter" "mongodb_sg_id" {
    name    = "/${var.project}/${var.environment}/mongodb.sg_id"
}

data "aws_ssm_parameter" "redis_sg_id" {
    name    = "/${var.project}/${var.environment}/redis.sg_id"
}

data "aws_ssm_parameter" "mysql_sg_id" {
    name    = "/${var.project}/${var.environment}/mysql.sg_id"
}

data "aws_ssm_parameter"  "rabbitmq_sg_id"{
    name    = "/${var.project}/${var.environment}/rabbitmq.sg_id"
}

data "aws_ssm_parameter" "ingress_alb_sg_id" {
    name    = "/${var.project}/${var.environment}/ingress_alb.sg_id"
}

data "aws_ssm_parameter" "eks_control_plane_sg_id" {
    name    = "/${var.project}/${var.environment}/eks_control_plane.sg_id"
}

data "aws_ssm_parameter" "eks_node_group_sg_id" {
    name    = "/${var.project}/${var.environment}/eks_node_group.sg_id"
}