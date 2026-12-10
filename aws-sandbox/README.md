# Variante con AWS (opcional)

Úsala solo si tienes una **cuenta de pruebas** y credenciales de **mínimo privilegio**. Si no, usa el laboratorio de la raíz del repositorio, que no necesita credenciales.

## Preparación (antes de la sesión)

1. Entra a esta carpeta: `cd aws-sandbox`
2. Copia las variables: `cp environments/sandbox.tfvars.example environments/sandbox.tfvars` y reemplaza `security_group_id` por el ID de un Security Group **de pruebas**.
3. Confirma la cuenta, la región y las credenciales activas (por ejemplo con `aws sts get-caller-identity`).
4. Inicializa: `terraform init`
5. Haz un plan de prueba **sin** el recurso nuevo: `terraform plan -var-file=environments/sandbox.tfvars` (debe decir que no hay cambios).

## Durante la demostración

- Agrega al `main.tf` el contenido de `snippets/regla_https_aws.tf.txt`.
- Corre `terraform fmt`, `terraform validate` y `terraform plan -var-file=environments/sandbox.tfvars`.
- El resultado esperado es: `Plan: 1 to add, 0 to change, 0 to destroy.`
- **No ejecutes `terraform apply`.**

## Ojo

- `192.0.2.10/32` es una dirección de documentación (RFC 5737), no un origen real autorizado.
- No mezcles reglas gestionadas con `aws_vpc_security_group_ingress_rule` y reglas en línea (`ingress {}`) del mismo Security Group.
- Si no hay acceso a AWS, muestra un plan sanitizado generado antes de la sesión o usa el laboratorio local.
- Después de tu primer `terraform init`, agrega al repositorio el archivo `.terraform.lock.hcl` que se genera.
