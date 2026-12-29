import { describe, test, expect, jest, beforeEach } from "@jest/globals";
import { handler } from "./index.mjs";

describe("Consumer Lambda", () => {
  beforeEach(() => {
    jest.clearAllMocks();
  });

  test("should process multiple SQS messages successfully", async () => {
    const event = {
      Records: [
        {
          messageId: "msg-1",
          body: JSON.stringify({
            orderId: "ORD101",
            product: "Laptop",
            quantity: 1,
          }),
        },
        {
          messageId: "msg-2",
          body: JSON.stringify({
            orderId: "ORD102",
            product: "Mobile",
            quantity: 2,
          }),
        },
      ],
    };

    const result = await handler(event);

    expect(result).toEqual({ batchItemFailures: [] });
  });
});