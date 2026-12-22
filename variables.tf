variable "location" {
  description = "Azure region"
  type        = string
  default     = "denmarkeast"
}

variable "name_prefix" {
  description = "Our names, used at the start of resource names"
  type        = string
  default     = "abdulhadi-yahya"
}

variable "student_name" {
  description = "Value of the StudentName tag"
  type        = string
  default     = "Abdulhadi Fathi, Yahya Alfatori"
}

variable "acr_name" {
  description = "Registry name: letters and numbers only, unique in all of Azure"
  type        = string
  default     = "abdulhadiyahya5197"
}

variable "node_count" {
  description = "Number of AKS nodes"
  type        = number
  default     = 2
}

variable "vm_size" {
  description = "Size of each AKS node"
  type        = string
  default     = "Standard_B2s"
}
