import { SQSClient, SendMessageCommand } from "@aws-sdk/client-sqs";

const sqsClient = new SQSClient({
  region: process.env.AWS_REGION || "eu-north-1",
});

function parseEvent(event) {
  if (!event) return {};
  if (typeof event.body === "string") {
    return JSON.parse(event.body);
  }
  return event;
}

export const handler = async (event) => {
  const queueUrl = process.env.SQS_QUEUE_URL;
  if (!queueUrl) {
    console.error("Missing required environment variable: SQS_QUEUE_URL");
    return {
      statusCode: 500,
      body: JSON.stringify({ message: "Server configuration error" }),
    };
  }

  try {
    const payload = parseEvent(event);
    const { orderId, product, quantity } = payload;

    if (!orderId || !product || quantity == null) {
      return {
        statusCode: 400,
        body: JSON.stringify({
          message: "Missing required fields: orderId, product, quantity",
        }),
      };
    }

    const order = {
      orderId,
      product,
      quantity,
      sentAt: new Date().toISOString(),
    };

    const response = await sqsClient.send(
      new SendMessageCommand({
        QueueUrl: queueUrl,
        MessageBody: JSON.stringify(order),
      })
    );

    return {
      statusCode: 200,
      body: JSON.stringify({
        message: "Order sent to SQS successfully",
        messageId: response.MessageId,
      }),
    };
  } catch (error) {
    console.error("Failed to send message to SQS:", error);

    return {
      statusCode: 500,
      body: JSON.stringify({
        message: "Failed to send order to SQS",
      }),
    };
  }
};