const path = require("path");
require("dotenv").config({ path: path.resolve(__dirname, ".env") });

const NORMAL_URL = process.env.WAF_TEST_URL;
const PAYLOAD_URL = process.env.WAF_PAYLOAD_URL;
const MODE = (process.env.WAF_EXPECTED_MODE || "block").toLowerCase();

describe("WAF rule test on /dev/order", () => {
  test("normal request passes", async () => {
    const res = await fetch(NORMAL_URL);
    expect(res.status).toBe(200);
  });

 
});