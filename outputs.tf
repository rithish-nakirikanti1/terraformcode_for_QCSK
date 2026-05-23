output "api_vm_public_ip" {
  value = module.api_vm.public_ip
}

output "math_worker_private_ip" {
  value = module.math_worker_vm.private_ip
}

output "state_worker_private_ip" {
  value = module.state_worker_vm.private_ip
}