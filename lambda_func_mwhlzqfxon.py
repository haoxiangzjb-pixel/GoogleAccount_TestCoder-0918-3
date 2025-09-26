def lambda_handler(event, context):
    """
    AWS Lambda function handler that returns a success message.
    
    :param event: The event data passed to the Lambda function.
    :param context: The runtime information of the Lambda function.
    :return: A dictionary containing a success message.
    """
    return {
        'statusCode': 200,
        'body': 'Function executed successfully!'
    }
