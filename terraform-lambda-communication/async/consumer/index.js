export const handler = async (event, context) => {
  console.log("Consumer Lambda started", { requestId: context?.awsRequestId });
  console.log("Received message:", event);

  const { orderId, action } = event ?? {};
  if (!orderId) {
    throw new Error("Missing required field: orderId");
  }

  console.log(`Processing order: ${orderId}`);
  console.log(`Action: ${action ?? "UNKNOWN"}`);

  return {
    message: "Consumer processed the event successfully",
    orderId,
  };
};