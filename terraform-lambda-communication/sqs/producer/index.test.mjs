import { jest, describe, test, expect, beforeEach } from "@jest/globals";
import { mockClient } from "aws-sdk-client-mock";
import { SQSClient, SendMessageCommand } from "@aws-sdk/client-sqs";
import { handler } from "./index.mjs";

const sqsMock = mockClient(SQSClient);

describe("Producer Lambda", () => {
  beforeEach(() => {
    sqsMock.reset();
    process.env.SQS_QUEUE_URL =
      "https://sqs.eu-north-1.amazonaws.com/123456789012/orders";
  });

  test("should send order message successfully to SQS", async () => {
    const event = { orderId: "ORD101", product: "Laptop", quantity: 1 };
    sqsMock.on(SendMessageCommand).resolves({ MessageId: "message-123" });
 
    const result = await handler(event);

    expect(result.statusCode).toBe(200);

    const calls = sqsMock.commandCalls(SendMessageCommand);
    expect(calls).toHaveLength(1);
    expect(calls[0].args[0].input.QueueUrl).toBe(process.env.SQS_QUEUE_URL);

    const sentBody = JSON.parse(calls[0].args[0].input.MessageBody);
    expect(sentBody).toMatchObject(event);
  });
});