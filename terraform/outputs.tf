output "application_url" {
  description = "Public LogiFleet frontend URL; API routes are served at /api through the same host."
  value       = "http://${aws_instance.app.public_ip}"
}

output "instance_id" {
  value = aws_instance.app.id
}
