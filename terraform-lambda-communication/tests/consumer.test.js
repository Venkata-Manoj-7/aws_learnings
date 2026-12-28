describe("AsyncConsumerLambda", () => {
  test("processes an order event with orderId and action", async () => {
    const { handler } = await import("../async/consumer/index.js");
    const event = { orderId: "ord-101", action: "PROCESS_ORDER" };
    const result = await handler(event);

    expect(result).toBeDefined();
  });
});
