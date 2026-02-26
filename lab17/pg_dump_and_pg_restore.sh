# pg_dump - Creating backups:
# Basic database backup to SQL file
pg_dump -h localhost -U username -d database_name > backup.sql

# Compressed custom format backup (recommended)
pg_dump -h localhost -U username -d database_name -Fc > backup.dump

# Backup specific tables only
pg_dump -h localhost -U username -d database_name -t employees -t departments > tables_backup.sql

# Backup with verbose output
pg_dump -h localhost -U username -d database_name -Fc -v > backup.dump

pg_restore - Restoring backups:
# Restore from custom format
pg_restore -h localhost -U username -d target_database backup.dump

# Restore to a new database (create database first)
createdb new_database
pg_restore -h localhost -U username -d new_database backup.dump

# Restore specific tables only
pg_restore -h localhost -U username -d database_name -t employees backup.dump

# Restore with parallel jobs for faster performance
pg_restore -h localhost -U username -d database_name -j 4 backup.dump



# Advanced pg_dump options:
# Schema-only backup
pg_dump -h localhost -U username -d database_name -s > schema_only.sql

# Data-only backup
pg_dump -h localhost -U username -d database_name -a > data_only.sql

# Exclude specific tables
pg_dump -h localhost -U username -d database_name -T log_table -T temp_data > backup_without_logs.sql


