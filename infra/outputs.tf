output "invoke_url" {
  description = "URL de invocación del API Gateway"
  value       = module.currency_lambda.invoke_url
}
