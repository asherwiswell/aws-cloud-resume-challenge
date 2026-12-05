
import importlib
import json
from unittest.mock import patch

import boto3
import pytest

from botocore.exceptions import ClientError
from moto import mock_aws


@pytest.fixture
def lambda_module(monkeypatch):

    # Configure a safe, isolated test environment.
    monkeypatch.setenv("AWS_ACCESS_KEY_ID", "testing")
    monkeypatch.setenv("AWS_SECRET_ACCESS_KEY", "testing")
    monkeypatch.setenv("AWS_SESSION_TOKEN", "testing")
    monkeypatch.setenv("AWS_DEFAULT_REGION", "us-east-1")

    monkeypatch.setenv(
        "TABLE_NAME",
        "cloud-resume-visitor-counter"
    )

    monkeypatch.setenv("COUNTER_ID", "resume")

    with mock_aws():

        # Create a mock DynamoDB resource.
        dynamodb = boto3.resource(
            "dynamodb",
            region_name="us-east-1"
        )

        # Create a mock visitor counter table.
        table = dynamodb.create_table(
            TableName="cloud-resume-visitor-counter",
            KeySchema=[
                {
                    "AttributeName": "id",
                    "KeyType": "HASH"
                }
            ],
            AttributeDefinitions=[
                {
                    "AttributeName": "id",
                    "AttributeType": "S"
                }
            ],
            BillingMode="PAY_PER_REQUEST"
        )

        # Initialize the mock visitor count.
        table.put_item(
            Item={
                "id": "resume",
                "visitor_count": 0
            }
        )

        # Load Lambda after mocking AWS services.
        from backend import lambda_function

        importlib.reload(lambda_function)

        yield lambda_function


def test_successful_response(lambda_module):

    response = lambda_module.lambda_handler({}, None)

    assert response["statusCode"] == 200


def test_counter_increment(lambda_module):

    response = lambda_module.lambda_handler({}, None)

    body = json.loads(response["body"])

    assert body["visitor_count"] == 1

    item = lambda_module.table.get_item(
        Key={"id": "resume"}
    )["Item"]

    assert item["visitor_count"] == 1


def test_multiple_executions(lambda_module):

    for expected_count in range(1, 4):

        response = lambda_module.lambda_handler({}, None)

        body = json.loads(response["body"])

        assert body["visitor_count"] == expected_count


def test_existing_counter(lambda_module):

    lambda_module.table.put_item(
        Item={
            "id": "resume",
            "visitor_count": 50
        }
    )

    response = lambda_module.lambda_handler({}, None)

    body = json.loads(response["body"])

    assert body["visitor_count"] == 51


def test_response_format(lambda_module):

    response = lambda_module.lambda_handler({}, None)

    assert response["headers"]["Content-Type"] == (
        "application/json"
    )

    body = json.loads(response["body"])

    assert isinstance(body["visitor_count"], int)


def test_database_failure(lambda_module):

    error = ClientError(
        {
            "Error": {
                "Code": "AccessDeniedException",
                "Message": "Simulated database failure"
            }
        },
        "UpdateItem"
    )

    with patch.object(
        lambda_module.table,
        "update_item",
        side_effect=error
    ):

        response = lambda_module.lambda_handler({}, None)

    body = json.loads(response["body"])

    assert response["statusCode"] == 500

    assert body["error"] == (
        "Unable to update visitor count"
    )

    assert "AccessDeniedException" not in response["body"]
