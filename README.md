# oyd-exercise-3-2 — Lambda Currency Converter

Ejercicio 3.2 del curso **Optimizaciones y Desempeño — Cloud Deployment Automation**.  
Despliega una función Lambda en Node.js con API Gateway usando un módulo Terraform reutilizable.

## Arquitectura

- **Lambda** (Node.js 22.x, arm64) — lógica de conversión de divisas  
- **API Gateway HTTP API** — expone `GET /rates` y `POST /convert`  
- **IAM Role** — permisos mínimos (solo CloudWatch Logs)

## Endpoints

| Método | Ruta | Descripción |
|--------|------|-------------|
| GET | `/rates` | Devuelve las tasas de cambio disponibles |
| POST | `/convert` | Convierte un monto entre dos divisas |

## Uso

~~~bash
# Ver tasas
curl https://acbp8ip870.execute-api.us-east-1.amazonaws.com/rates

# Convertir 100 USD a GTQ
curl -X POST https://acbp8ip870.execute-api.us-east-1.amazonaws.com/convert \
  -H 'Content-Type: application/json' \
  -d '{"from":"USD","to":"GTQ","amount":100}'
~~~

## Despliegue

~~~bash
cd app/ && zip function.zip index.js && cd ..
cd infra/
terraform init
terraform apply -var-file=envs/dev/dev.tfvars
~~~

## Evidence

~~~json
{
    "FunctionArn": "arn:aws:lambda:us-east-1:676206925447:function:currency-converter-dev",
    "State": "Active",
    "Arch": [
        "arm64"
    ]
}
~~~
