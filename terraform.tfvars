aws_region = "us-west-2"

existing_security_group_ids = ["sg-037036c7dbd8beeac"]
existing_subnet_group       = "default-vpc-0f3391e84c4f0ce79"

subnet_ids = [
  "subnet-09a5205170294f953",
  "subnet-0ad2a482ea544e2eb",
  "subnet-0e9b83d84add160b2",
  
]

source_db_host     = "recupe-qa-2025-11-05.c7ra6ugkdz52.us-west-2.rds.amazonaws.com"
source_db_port     = 5432
source_db_name     = "recupevone"
source_db_user     = "plethypsqlvone"
source_db_password = "devopsRecupe#20251110"

target_db_name     = "recupe"
target_db_user     = "recupe"
target_db_password = "Devopsrecupe#123"
target_db_port     = 5439
