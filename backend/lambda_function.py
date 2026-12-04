
import json
import os
import logging
import boto3

from botocore.exceptions import ClientError

logger = logging.getLogger()
logger.setLevel(logging.INFO)

dynamodb = boto3.resource("dynamodb")

table = dynamodb.Table(os.environ["TABLE_NAME"])
counter_id = os.environ["COUNTER_ID"]


def lambda_handler(event, context):
    try:
        response = table.update_item(
            Key={
                "id": counter_id
            },
            UpdateExpression="ADD visitor_count :increment",
            ExpressionAttributeValues={
                ":increment": 1
            },
            ReturnValues="UPDATED_NEW"
        )

        visitor_count = int(
            response["Attributes"]["visitor_count"]
        )

        logger.info(
            "Visitor count updated to %s",
            visitor_count
        )

        return {
            "statusCode": 200,
            "headers": {
                "Content-Type": "application/json"
            },
            "body": json.dumps({
                "visitor_count": visitor_count
            })
        }

    except ClientError:
        logger.exception("Failed to update visitor count")

        return {
            "statusCode": 500,
            "headers": {
                "Content-Type": "application/json"
            },
            "body": json.dumps({
                "error": "Unable to update visitor count"
            })
        }
