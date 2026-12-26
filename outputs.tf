output "jenkins_url" {
  value = "http://${aws_eip.jenkins.public_ip}:8080"
}

output "ssh_command" {
  value = "ssh -i ${var.key_name}.pem ubuntu@${aws_eip.jenkins.public_ip}"
}