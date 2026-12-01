const API_URL = "https://j4ye7zshe2.execute-api.eu-north-1.amazonaws.com/dev";

test("Complete order CRUD lifecycle", async () => {
  const orderId = 2020;

  // 1. CREATE
  const createResponse = await fetch(`${API_URL}/order`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      orderId,
      product: "Laptop",
      quantity: 2,
    }),
  });

  const createdOrder = await createResponse.json();
  expect(createResponse.status).toBe(201);
  expect(createdOrder.orderId).toBe(orderId);
  expect(createdOrder.product).toBe("Laptop");
  expect(createdOrder.quantity).toBe(2);

  // 2. READ
  const getResponse = await fetch(`${API_URL}/order/${orderId}`);
  const fetchedOrder = await getResponse.json();
  expect(getResponse.status).toBe(200);
  expect(fetchedOrder.order.product).toBe("Laptop");
  expect(fetchedOrder.order.quantity).toBe(2);

  // 3. UPDATE
  const updateResponse = await fetch(`${API_URL}/order/${orderId}`, {
    method: "PUT",
    headers: {
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      "product": "Keyboard",
      quantity: 3,
    }),
  });

  const updatedOrder = await updateResponse.json();
  expect(updateResponse.status).toBe(200);
  expect(updatedOrder.order.product).toBe("Keyboard");
  expect(updatedOrder.order.quantity).toBe(3);
 

  // 4. VERIFY UPDATED ORDER
  const verifyResponse = await fetch(`${API_URL}/order/${orderId}`);
  const verifiedOrder = await verifyResponse.json();
  expect(verifyResponse.status).toBe(200);
  expect(verifiedOrder.order.product).toBe("Keyboard");
  expect(verifiedOrder.order.quantity).toBe(3);

  // 5. DELETE
  const deleteResponse = await fetch(`${API_URL}/order/${orderId}`, {
    method: "DELETE",
  });
  const deletedOrder = await deleteResponse.json();
  expect(deleteResponse.status).toBe(200);
  expect(deletedOrder.order.orderId).toBe(orderId);

  // 6. VERIFY DELETION
  const finalResponse = await fetch(`${API_URL}/order/${orderId}`);
  expect(finalResponse.status).toBe(404);
}, 30000);