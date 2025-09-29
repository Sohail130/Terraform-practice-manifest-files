resource "aws_ssm_parameter" "xfusion-ssm-parameter" {
  name  = "xfusion-ssm-parameter"
  type  = "String"
  value = "xfusion-value"
}