# git-bitbucket-tf-workshop

Repositorio de entrenamiento para la demostración de la capacitación **Fundamentos de Git, Bitbucket y Terraform**.

No se conecta a infraestructura real: por defecto usa el recurso integrado `terraform_data`, que no necesita credenciales de AWS ni de ninguna nube.

## Qué incluye

```text
git-bitbucket-tf-workshop/
├── README.md
├── .gitignore               # excluye estados, planes, variables y secretos
├── versions.tf              # versión mínima de Terraform
├── main.tf                  # vacío: aquí se agrega el recurso en la demo
├── snippets/
│   └── regla_https_local.tf.txt   # recurso para pegar en main.tf
├── docs/
│   ├── DEMO.md              # guion de la demostración, minuto por minuto
│   └── PLANTILLA_PR.md      # plantilla para la descripción del PR
└── aws-sandbox/             # variante opcional con AWS (cuenta de pruebas)
```

La rama `main` ya trae un historial corto. También viene la rama `respaldo/RFC-DEMO-regla-https`, con el cambio de la demo ya hecho, para armar un PR de respaldo.

## Requisitos

- Git 2.23 o superior (usa `git switch`)
- Terraform 1.4 o superior
- Una cuenta de Bitbucket con permiso para crear repositorios

## Cómo dejarlo listo en Bitbucket

1. En Bitbucket, crea un repositorio **vacío** llamado `git-bitbucket-tf-workshop` (sin README ni `.gitignore`).
2. En esta carpeta, conecta el remoto y sube las ramas:

```bash
git remote add origin <URL_DEL_REPOSITORIO>
git push -u origin main
git push -u origin respaldo/RFC-DEMO-regla-https
```

3. Crea el PR de respaldo: rama `respaldo/RFC-DEMO-regla-https` hacia `main`.
4. Confirma que el repositorio no tenga pipelines que ejecuten `terraform apply` y que `main` tenga el control de revisión que quieras mostrar.
5. Si tu nombre o correo de Git no están configurados, usa `git config user.name` y `git config user.email`. Los commits de ejemplo usan un autor genérico.

## Probar el laboratorio en local

```bash
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan
```

En `main` el plan debe decir que no hay cambios. En la rama de respaldo, `Plan: 1 to add, 0 to change, 0 to destroy.`

## Importante

- Esto es material de entrenamiento, no un procedimiento productivo.
- No ejecutes `terraform apply`.
- No subas credenciales, tokens, llaves privadas ni archivos de estado.
