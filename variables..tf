variable "ami" {
    description = "Amazon machine image"
    type = string 
    default= "ami-03c870feb7c37e4ff"
}
variable "instanceType" {
    default = "t2.small"
}
variable "region_name" {
#    default = "us-east-1"  
}
variable "profile_name" {
    default = "default"
  
}
