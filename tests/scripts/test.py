import boto3

print(boto3.client("sts").get_caller_identity()["Arn"])

s3 = boto3.client("s3", region_name="ap-south-1")
response = s3.list_objects_v2(Bucket="rahman-ecommerce-lakehouse", MaxKeys=5)
print([o["Key"] for o in response.get("Contents", [])])
