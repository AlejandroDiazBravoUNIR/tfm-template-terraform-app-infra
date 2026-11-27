# tfm-template-terraform-app-infra

Infraestructura de una aplicación contenedorizada sobre la VPC de un entorno:

- ECR (repositorio privado con política de ciclo de vida)
- Clúster ECS sobre una instancia EC2 (Auto Scaling Group de 1 instancia, IP pública, sin balanceador ni NAT)
- Task definition (modo bridge), servicio ECS, grupo de logs y security group
- Roles IAM de instancia y de ejecución de tareas

La red se lee del estado remoto del entorno (`envs/<entorno>/terraform.tfstate`).
El servicio se crea con `desired_count = 0`: el primer despliegue de la aplicación (autoservicio 4) registra la imagen real y lo escala a 1.

Los valores parametrizables están en `terraform/terraform.tfvars`.
