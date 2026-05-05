output "invoke_url" {
  description = "URL de invocación del stage de API Gateway"
  value       = aws_apigatewayv2_stage.default.invoke_url
}
