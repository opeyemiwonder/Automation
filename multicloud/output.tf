output "aws_instance_public_ip" {
  description = "ec2 public IP"
  value       = aws_instance.ubuntu.public_ip
}

output "aws_instance_id" {
  value = aws_instance.ubuntu.id
}

output "azure_vm_public_ip" {
  description = "Azure VM public IP"
  value       = azurerm_public_ip.main.ip_address
}

output "azure_vm_name" {
  value = azurerm_linux_virtual_machine.ubuntu.name
}
