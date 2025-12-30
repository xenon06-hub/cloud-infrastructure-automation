import boto3

rds = boto3.client('rds')

def lambda_handler(event, context):
    rds.create_db_snapshot(
        DBSnapshotIdentifier="auto-snapshot",
        DBInstanceIdentifier="portfolio-db"
    )
