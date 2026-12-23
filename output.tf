
output "load_balancer_ip" {
  value = var.required["loadbalancer"] == true? google_compute_global_address.lb_ip[0].address : null
}
output "APP_URL" {
    value = var.required["loadbalancer"] == true? "http://${google_compute_global_address.lb_ip[0].address}" : null
}