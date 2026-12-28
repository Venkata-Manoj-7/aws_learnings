import { jest } from "@jest/globals";

const sendMock = jest.fn(async () => ({ StatusCode: 202 }));

await jest.unstable_mockModule("@aws-sdk/client-lambda", () => ({
  LambdaClient: jest.fn(() => ({ send: sendMock })),
  InvokeCommand: jest.fn((input) => ({ input })),
}));

const { handler } = await import("../async/producer/index.js");

describe("AsyncProducerLambda", () => {
  test("invokes consumer asynchronously with orderId", async () => {
    process.env.CONSUMER_LAMBDA_NAME = "AsyncConsumerLambda";
    sendMock.mockClear();

    const result = await handler({ orderId: "ord-101", action: "PROCESS_ORDER" });

    expect(sendMock).toHaveBeenCalledTimes(1);
    const command = sendMock.mock.calls[0][0];
    expect(command.input.FunctionName).toBe("AsyncConsumerLambda");
    expect(command.input.InvocationType).toBe("Event");
    expect(result).toBeDefined();
  });
});
