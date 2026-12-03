# VetCare-AWS

## Descripción del proyecto
Implementación de una arquitectura de tres capas en AWS para una clínica veterinaria, desarrollada para el Examen Final Transversal de Soluciones Cloud (CCY0010) de Duoc UC.

## Servicios AWS utilizados
- Amazon VPC.
- Amazon EC2 (t3.micro).
- Application Load Balancer.
- Auto Scaling Group.
- Amazon RDS MySQL Multi-AZ (db.t4g.micro).
- Amazon S3.
- Security Groups.
- Internet Gateway.

## Diagrama de arquitectura
![Arquitectura AWS](VetCare_AWS_corregido.drawio.png)

## Características implementadas
- Distribución en dos zonas de disponibilidad.
- Balanceo de carga HTTP.
- Escalamiento automático según utilización de CPU.
- Base de datos en subredes privadas.
- Replicación Multi-AZ.
- Almacenamiento privado S3 con ciclo de vida.
- Despliegue automatizado mediante User Data.

## Código fuente
- `index.php`: aplicación web VetCare.
- `user-data.sh`: script de instalación y despliegue.

## Validaciones realizadas
- Acceso a la aplicación mediante el ALB.
- Dos instancias EC2 saludables.
- Conectividad entre EC2 y RDS.
- Almacenamiento de archivos en S3.

## Alcance
El formulario de reservas es demostrativo. La persistencia de citas y la integración directa de S3 con la aplicación quedan pendientes.

## Información académica
- Institución: Duoc UC.
- Asignatura: Soluciones Cloud (CCY0010).
- Evaluación: Examen Final Transversal.
- Año: 2026.

