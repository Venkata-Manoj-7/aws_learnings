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
  test("should return 500 when SQS SendMessage fails", async () => {
    const event = { orderId: "ORD102", product: "Keyboard", quantity: 2 };
    sqsMock.on(SendMessageCommand).rejects(new Error("SQS throttling"));

    const result = await handler(event);

    expect(result.statusCode).toBe(500);
    expect(JSON.parse(result.body).message).toMatch(/failed/i);
  });

  test("should return 400 when required order fields are missing", async () => {
    const invalidEvent = { orderId: "ORD103" };

    const result = await handler(invalidEvent);

    expect(result.statusCode).toBe(400);
    expect(sqsMock.commandCalls(SendMessageCommand)).toHaveLength(0);
  });
});