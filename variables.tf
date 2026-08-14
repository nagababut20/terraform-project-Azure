variable "location" {
  description = "The Azure region to deploy resources"
  type        = string
}
variable "rg1_name" {
  description = "The name of the resource group"
  type        = string
}

variable "vnet1_address_space_list" {
  description = "The address spaces for the virtual network"
  type        = list(string)
}
variable "environment" {
  description = "The environment for the virtual network"
  type        = string
}
variable "owner" {
  description = "The owner of the virtual network"
  type        = string
}

variable "vnet1_subnet1_cidr_block" {
  description = "The CIDR block for subnet 1 in Vnet1"
  type        = list(string)
}
variable "vnet1_subnet2_cidr_block" {
  description = "The CIDR block for subnet 2 in Vnet1"
  type        = list(string)
}
variable "vnet1_subnet3_cidr_block" {
  description = "The CIDR block for subnet 3 in Vnet1"
  type        = list(string)
}