# AWS Lambda Communication Using Amazon SQS

## 1. Project Overview

This project demonstrates asynchronous communication between two AWS Lambda functions using Amazon Simple Queue Service (SQS).

**Objective:** Understand and implement Producer–Consumer communication using SQS and Terraform.

## 2. Architecture

Producer Lambda → Amazon SQS → Consumer Lambda

## 3. Exploration and Learning

### 3.1 Introduction to Amazon SQS
- Amazon SQS (Simple Queue Service) is a fully managed AWS messaging service.
- It allows different applications or services to communicate through messages.
- SQS stores messages until consumers retrieve and process them.
- It helps separate Producer and Consumer, reducing direct dependency between them.

### 3.2 SQS Communication Flow
1. Producer Lambda creates and sends a message to SQS.
2. SQS stores the message in the queue.
3. Event Source Mapping polls the queue and retrieves available messages.
4. Event Source Mapping invokes Consumer Lambda with the messages.
5. After successful processing, messages are deleted from the queue.

### 3.3 SQS Queue Types

**Standard Queue**
- Supports high message throughput.
- Message ordering is not guaranteed.
- Duplicate message delivery is possible.

**FIFO Queue**
- FIFO means First In, First Out.
- Maintains message order within a message group.
- Supports deduplication to reduce duplicate messages.

### 3.4 Lambda and SQS Integration
- Event Source Mapping connects an SQS queue with Consumer Lambda.
- It polls the queue for available messages.
- It retrieves messages and invokes Consumer Lambda.
- Messages can be delivered in batches.

## 4. Key Learning

- SQS acts as a message buffer between Producer and Consumer.
- Producer does not need to wait for Consumer processing.
- Consumer can process messages when available.
- Event Source Mapping manages polling and Lambda invocation.
- Successfully processed messages are deleted from SQS.
## 5. Planned Implementation

- Create an SQS queue using Terraform.
- Implement Producer Lambda to send messages.
- Implement Consumer Lambda to process messages.
- Configure required IAM permissions.
- Configure Event Source Mapping.
- Deploy and test the complete communication flow.

## 6. Technologies

- AWS Lambda
- Amazon SQS
- Terraform
- Node.js