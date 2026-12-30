# Infra identity 

variable "vm_name" {
  description = "LLM VM Name"
  type        = string
  default     = "llm-server"
}

variable "flavor" {
  description = "OpenStack VM flavor"
  type        = string
  default     = "g-a4000.x1"
}

variable "image" {
  description = "Base OS image name"
  type        = string
  default     = "ubuntu-jammy-22.04-nogui"
}

variable "keypair" {
  description = "OpenStack SSH keypair"
  type        = string
}

# Model storage

variable "model_volume_size" {
  description = "Size of Cinder volume in GB for model weights"
  type        = number
  default     = 100
}

# User data storage

variable "appdata_volume_size" {
  description = "Size in GB of the Cinder volume for application data"
  type        = number
  default     = 20
}

# Network

variable "network" {
  description = "OpenStack network"
  type        = string
  default     = "Internal"
}