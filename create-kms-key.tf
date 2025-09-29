resource "aws_kms_key" "symmetric_key" {
  description             = "An symmetric encryption KMS key"
  is_enabled  = true
  tags = {
    Name = "datacenter-kms-key"
  }
}

resource "null_resource" "encrypt_sensitive_file" {
  depends_on = [aws_kms_key.symmetric_key]

  provisioner "local-exec" {
    command = <<EOT
      aws kms encrypt \
        --key-id ${aws_kms_key.symmetric_key.id} \
        --plaintext fileb:///home/bob/terraform/SensitiveData.txt \
        --query CiphertextBlob \
        --output text > /home/bob/terraform/EncryptedData.bin
    EOT
  }
}

resource "null_resource" "decrypt_sensitive_file" {
  depends_on = [null_resource.encrypt_sensitive_file]

  provisioner "local-exec" {
    command = <<EOT
      base64 --decode /home/bob/terraform/EncryptedData.bin > /home/bob/terraform/EncryptedData.raw
      aws kms decrypt \
        --ciphertext-blob fileb:///home/bob/terraform/EncryptedData.raw \
        --query Plaintext \
        --output text | base64 --decode > /home/bob/terraform/DecryptedData.txt
    EOT
  }
}


output "kke_kms_key_name" {
  value = aws_kms_key.symmetric_key.tags["Name"]
}