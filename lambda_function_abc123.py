def lambda_handler(event, context):
    """
    A simple AWS Lambda function that returns a success message.
    """
    return {
        'statusCode': 200,
        'body': 'Lambda function executed successfully!'
    }

# Example event and context for local testing (optional)
if __name__ == "__main__":
    # Simulate an event
    test_event = {}
    # Simulate a context object (basic)
    class LambdaContext:
        def __init__(self):
            self.function_name = "test_function"
            self.memory_limit_in_mb = 128
            self.invoked_function_arn = "arn:aws:lambda:us-east-1:123456789012:function:test"
            self.aws_request_id = "test-request-id"

    test_context = LambdaContext()

    # Call the handler
    result = lambda_handler(test_event, test_context)
    print(result)
