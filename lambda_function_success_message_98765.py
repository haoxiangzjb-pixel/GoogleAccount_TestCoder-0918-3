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
    # Simulate a test call
    test_event = {}
    test_context = type('obj', (object,), {'invoked_function_arn': 'test_arn'})()
    result = lambda_handler(test_event, test_context)
    print(result)
