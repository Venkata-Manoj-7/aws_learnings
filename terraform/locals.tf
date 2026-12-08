locals {
  lambda_common_excludes = [
    ".git",
    ".gitignore",
    "terraform",
    "tests",
    "__tests__",
    "*.test.js",
    "*.md",
  ]

  order_lambda_excludes = concat(
    local.lambda_common_excludes,
    ["price-calculation-lambda"]
  )

  price_lambda_excludes = concat(
    local.lambda_common_excludes,
    ["order-lambda"]
  )
}