import boto3
import time

# Yeh script AWS ko bolega ki hamare role ke liye policy generate karo
client = boto3.client('access-analyzer')

def start_policy_generation():
    response = client.start_policy_generation(
        policyGenerationDetails={
            'principalArn': 'arn:aws:iam::YOUR_ACCOUNT_ID:role/project-2-dev-role'
        },
        cloudTrailDetails={
            'trails': [
                {
                    'trailArn': 'arn:aws:cloudtrail:us-east-1:YOUR_ACCOUNT_ID:trail/YOUR_TRAIL_NAME',
                    'regions': ['us-east-1'],
                    'allRegions': False
                },
            ]
        }
    )
    print(f"Policy Generation Started. ID: {response['jobId']}")

start_policy_generation()