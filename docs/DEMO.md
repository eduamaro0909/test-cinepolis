# Guion de la demostración (6 minutos)

Cambio de ejemplo: proponer una regla de ingreso TCP/443. Por defecto se usa el laboratorio **sin credenciales** (recurso `terraform_data`); la variante con AWS está en `aws-sandbox/`.

## Antes de la sesión

- [ ] El repositorio ya está en Bitbucket (ver el README) y no dispara ningún pipeline de despliegue al hacer Merge.
- [ ] Git y Terraform instalados (`git --version`, `terraform version`; Terraform 1.4 o superior).
- [ ] Hay un revisor asignado para el PR de la demo.
- [ ] Tienes un **PR de respaldo** (rama `respaldo/RFC-DEMO-regla-https` hacia `main`) por si falla la red.
- [ ] Probaste todo una vez de principio a fin, en una carpeta aparte.

## Minuto 1: obtener el repositorio y crear la rama

```bash
git clone <URL_DEL_REPOSITORIO>
cd git-bitbucket-tf-workshop
git switch main
git pull --ff-only
git switch -c feature/RFC-DEMO-regla-https
```

## Minuto 2: editar `main.tf`

Agrega al final de `main.tf` el contenido de `snippets/regla_https_local.tf.txt`:

```hcl
resource "terraform_data" "regla_https_demo" {
  input = {
    protocol = "tcp"
    port     = 443
    source   = "192.0.2.10/32"
    purpose  = "RFC-DEMO"
  }
}
```

`192.0.2.10/32` es una dirección reservada para documentación: no representa un origen real autorizado.

## Minutos 3 y 4: validar y revisar el plan

```bash
terraform init
terraform fmt
terraform validate
terraform plan
```

Resultado esperado:

```text
Plan: 1 to add, 0 to change, 0 to destroy.
```

Para enseñar el contraste, corre `terraform plan` también **antes** de agregar el recurso: debe decir que no hay cambios. **No ejecutes `terraform apply`.**

## Minuto 5: guardar y subir

```bash
git status
git diff
git add main.tf
git diff --staged
git commit -m "RFC-DEMO: propone regla HTTPS para sandbox"
git push -u origin feature/RFC-DEMO-regla-https
```

## Minuto 6: Pull Request en Bitbucket

- Origen: `feature/RFC-DEMO-regla-https`
- Destino: `main`
- Título: `RFC-DEMO | Propuesta de regla HTTPS en sandbox`
- Descripción: usa `docs/PLANTILLA_PR.md`
- Revisores: los acordados para el repositorio de entrenamiento
- Evidencia: la diferencia de código y el resumen del plan

Muestra la aprobación y el Merge con el PR de respaldo, o hazlo en vivo solo si el repositorio no despliega nada. El plan final y la ejecución le corresponden al proceso autorizado.

## Después de la demo (limpieza)

```bash
git switch main
git branch -D feature/RFC-DEMO-regla-https
git push origin --delete feature/RFC-DEMO-regla-https
```

## Si algo falla

| Situación | Qué hacer |
|---|---|
| `git pull --ff-only` dice que las ramas divergieron | No fuerces nada: revisa con `git status` y `git log --oneline -5` qué pasó. |
| No hay red o Bitbucket no responde | Muestra el PR de respaldo ya creado. |
| `terraform` no está instalado | Muestra la salida del plan sanitizada que dejaste lista. |
| Se te pasó un cambio de más en el commit | `git restore --staged <archivo>` y vuelve a revisar con `git diff --staged`. |
