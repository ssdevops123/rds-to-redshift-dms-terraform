# Source (RDS)
# Source: RDS
# Source: RDS
resource "aws_dms_endpoint" "recupe_source_endpoint" {
  endpoint_id   = "recupe-source-endpoint"
  endpoint_type = "source"
  engine_name   = "postgres"
  server_name   = var.source_db_host
  port          = var.source_db_port
  database_name = var.source_db_name
  username      = var.source_db_user
  password      = var.source_db_password
  ssl_mode      = "require"

  lifecycle {
    prevent_destroy = true
  }
}

# Target: Redshift Serverless
resource "aws_dms_endpoint" "recupe_target_endpoint" {
  endpoint_id   = "recupe-target-redshift"
  endpoint_type = "target"
  engine_name   = "redshift-serverless"
  server_name   = aws_redshiftserverless_workgroup.recupe_wg.endpoint[0].address
  port          = 5439
  database_name = aws_redshiftserverless_namespace.recupe_ns.db_name
  username      = aws_redshiftserverless_namespace.recupe_ns.admin_username
  password      = var.target_db_password
  ssl_mode      = "none"

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_dms_replication_subnet_group" "recupe_dms_subnet" {
  replication_subnet_group_id          = "recupe-dms-subnet"
  replication_subnet_group_description = "DMS replication subnet group for Redshift Serverless migration"
  subnet_ids                           = var.subnet_ids
}

resource "aws_dms_replication_config" "recupe_serverless" {
  replication_config_identifier = "recupe-serverless-task-2"
  replication_type              = "full-load-and-cdc"

  source_endpoint_arn = aws_dms_endpoint.recupe_source_endpoint.endpoint_arn
  target_endpoint_arn = aws_dms_endpoint.recupe_target_endpoint.endpoint_arn

  compute_config {
    availability_zone           = "us-west-2b"
    min_capacity_units          = 2
    max_capacity_units          = 4
    replication_subnet_group_id = aws_dms_replication_subnet_group.recupe_dms_subnet.replication_subnet_group_id
    vpc_security_group_ids      = [aws_security_group.dms_sg.id]
  }

  replication_settings = jsonencode({
    Logging        = { EnableLogging = true }
    TargetMetadata = { SupportLobs = true }
    IamRoleArn     = aws_iam_role.dms_role.arn
  })

  table_mappings = jsonencode({
    rules = [
      {
        "rule-type"      = "selection"
        "rule-id"        = "1"
        "rule-name"      = "migrate-all"
        "object-locator" = { "schema-name" = "%", "table-name" = "%" }
        "rule-action"    = "include"
      }
    ]
  })
}
