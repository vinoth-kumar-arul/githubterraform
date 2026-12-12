# variable "location" {
#     type = string
#     default = "southindia"  
# }
# variable "ip_address" {
#     type = object({
#       address_space = list(string)
#       address_prefix = list(string)
#     })

#     default = {
#         address_space=["10.0.0.0/16", "192.16.0.0/16", "198.16.0.0/16"]
#         address_prefix=["10.0.1.0/24","192.16.1.0/24","198.16.0.0/24"]
#     }
# }
# variable "map_ip_address" {
#     type = map(list(string))
#     default = {
#       "Prod-VNET" = ["172.16.0.0/16"]
#       "NonProd-VNET" = ["176.17.0.0/16"]
#       Dev-VNET = ["190.15.0.0/16"]
#     }
  
# }

# variable "list_ipaddress" {
#     type = list(string)
#     default = [ "11.0.0.0/16", "12.0.0.0/16", "13.0.0.0/16" ]
      
# }

# variable "single_list_ipaddress" {
#     type = string
#     default = "168.0.0.0/16"
  
# }

# variable "map_object_ipaddress" {
#     type = map(object({
#             address_space = list(string)
#       location = string
#     }))
#   default = {
#     "Prod_12" = {
#         location="southindia"
#         address_space=["15.0.0.0/16"]
              
#     }
#     Prod_21= {
#         location="eastus"
#         address_space=["16.0.0.0/16"]
#     }
#   }
#   }
# #this code is not correct
# # variable "testwithoutobject" {
# #     type = list(string)
# #     default = [
# #         address_space=["10.0.0.0/16", "192.16.0.0/16", "198.16.0.0/16"]
# #         address_prefix=["10.0.1.0/24","192.16.1.0/24","198.16.0.0/24"]
# #     ]
  
# # }


# locals {
#   rules={
#     allow_rdp={
#     priority    = 100
#     destination_port_range  = 3389
#     access  =   "Allow"

#     }
#     allow_http={
#     priority    = 110
#     destination_port_range  = 80
#     access  =   "Allow"
#     }
#   }
# }

# variable "nsg_name" {
#     type = string
#     default = "dev"
  
# }


# variable "vm_password" {
#   type = string
#   sensitive = true
  
# }