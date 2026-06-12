/*output "privateip" {
  description = "The allocated Azure Public IP address."
  value       = azurerm_network_interface.web_nic.private_ip_address
} 

output "resource_group_name" {
  description = "The resource group"
  value       = azurerm_public_ip.web_vm_publicip.ip_address
} 
*/
output "vm_private_ips" {
  description = "Private IP addresses of all Linux VMs"

  value = {
    for vm_name, nic in azurerm_network_interface.web_nic :
    vm_name => nic.private_ip_address
  }
}