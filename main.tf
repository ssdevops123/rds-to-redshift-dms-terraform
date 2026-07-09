resource "aws_redshiftserverless_namespace" "recupe_ns" {
  namespace_name      = "recupe-namespace"
  db_name             = var.target_db_name
  admin_username      = var.target_db_user
  admin_user_password = var.target_db_password
}

resource "aws_redshiftserverless_workgroup" "recupe_wg" {
  workgroup_name       = "recupe-workgroup"
  namespace_name       = aws_redshiftserverless_namespace.recupe_ns.namespace_name
  base_capacity        = var.redshift_base_capacity
  subnet_ids           = var.subnet_ids
  security_group_ids   = [aws_security_group.redshift_sg.id]
  publicly_accessible  = true
  enhanced_vpc_routing = true
  depends_on           = [aws_redshiftserverless_namespace.recupe_ns]
}
