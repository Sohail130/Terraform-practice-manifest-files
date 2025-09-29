locals {
  prefix = terraform.workspace
}
resource "aws_api_gateway_rest_api" "MyDemoAPI" {
  count = length(var.KKE_API_NAMES)

  name = "${local.prefix}-${var.KKE_API_NAMES[count.index]}"

  provisioner "local-exec" {
    command = "echo 'Created API Gateway ${self.name} in workspace ${terraform.workspace}' >> /home/bob/terraform/apigateway.log"
  }

}

resource "aws_cloudwatch_log_group" "cw_log_group" {
  count = length(var.KKE_API_NAMES)

  name              = "/aws/apigateway/${local.prefix}-${var.KKE_API_NAMES[count.index]}"
  retention_in_days = 7

  provisioner "local-exec" {
    command = "echo 'Created Log Group ${self.name} in workspace ${terraform.workspace}' >> /home/bob/terraform/loggroups.log"
  }
}

variable "KKE_API_NAMES" {
  type = list(string)
}

#terraform.tfvars
# KKE_API_NAMES = ["xfusion-api-1","xfusion-api-2"]

output "kke_api_gateway_names" {
  value = [for api in aws_api_gateway_rest_api.MyDemoAPI : api.name]
}

output "kke_log_group_names" {
  value = [for lg in aws_cloudwatch_log_group.cw_log_group : lg.name]
}
