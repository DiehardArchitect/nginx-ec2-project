output "nginx_public_ip" {
  description = "Public IP of the NGINX server"
  value       = aws_instance.nginx.public_ip
}

output "ssh_command" {
  description = "SSH command to connect"
  value       = "ssh -i ~/.ssh/id_rsa ubuntu@${aws_instance.nginx.public_ip}"
}