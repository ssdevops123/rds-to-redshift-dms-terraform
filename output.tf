output "redshift_serverless_workgroup_endpoint" {
  value = aws_redshiftserverless_workgroup.recupe_wg.endpoint
}

output "redshift_database_name" {
  value = aws_redshiftserverless_namespace.recupe_ns.db_name
}

output "dms_replication_config_identifier" {
  value = aws_dms_replication_config.recupe_serverless.replication_config_identifier
}
