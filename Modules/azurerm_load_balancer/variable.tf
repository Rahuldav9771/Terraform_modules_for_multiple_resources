

variable "load_balancer" {
    type = map(object({
        name                 = string
        resource_group_name  = string
        location             = string
            public_ip_name = string

        }))
 
}