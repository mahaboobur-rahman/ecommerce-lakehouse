import boto3
from botocore.exceptions import ClientError
from pathlib import Path

BUCKET = 'rahman-ecommerce-lakehouse'
LOCAL_DIR = Path('data/raw')
PREFIX = 'bronze/olist'

s3 = boto3.client('s3')

def check_bucket():
    try:
        s3.head_bucket(Bucket = BUCKET)
        print(f'Bucket "{BUCKET}" is reacheable')
    except ClientError as e:
        raise SystemExit(f'Cannot access bucket {e}')

def upload_files():
    files = sorted(LOCAL_DIR.glob('*.csv'))
    print(f'Found {len(files)} CSV files')
    for f in files: 
        table = f.stem.replace('olist_', '').replace('_dataset', '')
        key = f'{PREFIX}/{table}/{f.name}'
        s3.upload_file(str(f), BUCKET, key)
        print(f'uploaded {f.name} -> s3://{BUCKET}/{key}')

if __name__ == '__main__':
    check_bucket()
    upload_files()
