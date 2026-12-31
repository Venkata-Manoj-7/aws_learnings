export const handler = async (event) => {
  console.log("Received SQS event:", JSON.stringify(event));

  const records = event?.Records ?? [];
  const batchItemFailures = [];

  for (const record of records) {
    try {
      const order = JSON.parse(record.body);

      console.log("Processing order:", order.orderId);
      console.log("Product:", order.product);
      console.log("Quantity:", order.quantity);
    } catch (error) {
      console.error("Failed to process SQS message:", {
        messageId: record.messageId,
        error,
      });
      batchItemFailures.push({ itemIdentifier: record.messageId });
    }
  }

  return { batchItemFailures };
};