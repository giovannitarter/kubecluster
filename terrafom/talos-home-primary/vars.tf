
variable "cluster_name" {
  description = "A name to provide for the Talos cluster"
  type        = string
  default     = "talos-home-primary"
}

variable "cluster_endpoint" {
  description = "The endpoint for the Talos cluster"
  type        = string
  default = "https://talos-home-primary.lan:6443"
}

variable "kube_vip" {
  description = "Virtual IP address for the Kubernetes API"
  type        = string
  default     = "192.168.2.80"
}


variable "kube_version" {
  description = "Kubernetes version"
  type        = string
  default = "1.37.0"
}


variable "pve_endpoint" {
  type = string
}

variable "pve_node" {
  type = string
}

variable "pve_valid_cert" {
  type = bool
}

variable "pve_username" {
  description = "Proxmox username"
  type        = string
  sensitive   = true
}

variable "pve_password" {
  description = "Proxmox password"
  type        = string
  sensitive   = true
}


variable "talos_version" {
  description = "Kubernetes version"
  type        = string
  default = "1.14.7"
}


variable "nodes" {

  type = map(object({
    type = string
    pvenode = string
    addr = string
    cird = string
    priority = number
    mac = string
    mem = optional(number)
    }))

  default = {
    talos-home-primary-cp1 = {
      type = "controlplane",
      pvenode = "pvelaptop",
      addr = "192.168.2.86",
      cird = "24",
      priority = 101
      mac = "bc:24:11:02:4d:86"
      mem = 6144,
    },
  }
}
