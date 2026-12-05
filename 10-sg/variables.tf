variable "project" {
    type = string
    default   = "roboshop"

}

variable "environment" {
    type  = string
    default  = "dev"
}

variable "sg_names" {
    type = list 
    default = [
        #Database
        "mongodb", "redis", "mysql", "rabbitmq",
        
        "ingress_alb",

        "eks_control_plane","eks_node_group",
        # Bastion
        "bastion",
        # Openvpn
        "openvpn"
    ]


    }
