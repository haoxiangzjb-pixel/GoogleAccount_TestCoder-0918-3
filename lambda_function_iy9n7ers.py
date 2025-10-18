import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): Event data passed to the Lambda function
    context (object): Runtime information of the Lambda function
    
    Returns:
    dict: Response object with success message
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'body': json.dumps({
            'message': 'Success! Lambda function executed successfully.',
            'status': 'OK'
        }),
        'headers': {
            'Content-Type': 'application/json',
        }
    }
    
    return response


# Example usage (this would typically be handled by AWS Lambda runtime)
if __name__ == "__main__":
    # Simulate a Lambda call
    result = lambda_handler({}, {})
    print(json.dumps(result, indent=2))