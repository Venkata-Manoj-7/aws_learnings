import { LambdaClient, InvokeCommand } from "@aws-sdk/client-lambda";
const lambda = new LambdaClient({
    region: process.env.AWS_REGION,
});

export const handler = async (event) => {
  console.log("Producer Lambda started");

  const parsedEvent = typeof event?.body === "string" ? JSON.parse(event.body) : event ?? {};
  const message = {
    orderId: parsedEvent.orderId,
    action: "PROCESS_ORDER",
    timestamp: new Date().toISOString(),
  };
  console.log("Message prepared:", message);

  const response = await lambda.send(
    new InvokeCommand({
      FunctionName: process.env.CONSUMER_LAMBDA_NAME,
      InvocationType: "Event",
      Payload: Buffer.from(JSON.stringify(message)),
    })
  );

  return {
    statusCode: 200,
    body: JSON.stringify({
      message: "Producer executed successfully",
      invokeStatusCode: response.StatusCode,
      data: message,
    }),
  };
};