# DMS Serverless SG
resource "aws_security_group" "dms_sg" {
  name        = "dms-serverless-sg"
  description = "SG for DMS Serverless"
  vpc_id      = "vpc-0f3391e84c4f0ce79"
}

resource "aws_security_group_rule" "dms_out_rds" {
  type              = "egress"
  from_port         = 5432
  to_port           = 5432
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.dms_sg.id
}

resource "aws_security_group_rule" "dms_out_redshift" {
  type              = "egress"
  from_port         = 5439
  to_port           = 5439
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.dms_sg.id
}

# RDS SG
resource "aws_security_group" "rds_sg" {
  name        = "rds-postgres-sg"
  description = "Allow DMS access to RDS"
  vpc_id      = "vpc-0f3391e84c4f0ce79"
}

resource "aws_security_group_rule" "rds_in_from_dms" {
  type                     = "ingress"
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rds_sg.id
  source_security_group_id = aws_security_group.dms_sg.id
}

# Redshift SG
resource "aws_security_group" "redshift_sg" {
  name        = "redshift-serverless-sg"
  description = "Allow DMS access to Redshift Serverless"
  vpc_id      = "vpc-0f3391e84c4f0ce79"
}

resource "aws_security_group_rule" "redshift_in_from_dms" {
  type                     = "ingress"
  from_port                = 5439
  to_port                  = 5439
  protocol                 = "tcp"
  security_group_id        = aws_security_group.redshift_sg.id
  source_security_group_id = aws_security_group.dms_sg.id
}
