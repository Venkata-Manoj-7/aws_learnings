locals {
  lambda_excludes = [
    "*.test.mjs",
    "package.json",
    "package-lock.json"
  ]
}