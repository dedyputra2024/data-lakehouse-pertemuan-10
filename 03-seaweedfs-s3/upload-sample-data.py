import os
import boto3

s3 = boto3.client(
    's3',
    aws_access_key_id='admin',
    aws_secret_access_key='secret',
    endpoint_url='http://localhost:8333'
)

bucket = 'my-bucket'
buckets = [b['Name'] for b in s3.list_buckets().get('Buckets', [])]
if bucket not in buckets:
    s3.create_bucket(Bucket=bucket)

folder = os.path.join(os.path.dirname(__file__), 'resources')
for fname in sorted(os.listdir(folder)):
    fpath = os.path.join(folder, fname)
    if os.path.isfile(fpath):
        s3.upload_file(fpath, bucket, fname)
        print(f"upload ok: {fname}")
