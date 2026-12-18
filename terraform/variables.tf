variable "resource_group_name" {
  description = "Nom du groupe de ressources"
  type        = string
  default     = "rg-final-cicd"
}

variable "location" {
  description = "Region Azure"
  type        = string
  default     = "francecentral"
}

variable "vm_name" {
  description = "Nom de la VM de production"
  type        = string
  default     = "vm-final-cicd-prod"
}

variable "vm_size" {
  description = "Taille de la machine virtuelle"
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "Utilisateur administrateur"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  description = "Chemin de la cle SSH publique"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}

variable "client_ip" {
  description = "Adresse IP publique autorisee au format CIDR"
  type        = string
}