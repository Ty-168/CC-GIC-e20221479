# Cloud Lab 6 Submission — S3 Events with AWS Lambda

Copy this template to `cc-lab-YOUR_ID/lab6/README.md` in your own repository. Follow [the instructions](lab6-instruction.md). Put your screenshots in `lab6/images/` and your function code in `lab6/lambda_function.py`.

- **Student name:**
- **Student ID:**
- **Learner Lab user name:**
- **Bucket name:**
- **Date completed:**

---

## Files sorted by type

![Uploaded file moved into its type folder](images/01-s3-organized.png)

Which files did you upload, and which folders did the function create?

## CloudWatch logs

![CloudWatch log events](images/02-cloudwatch-logs.png)

## Function code

My function code is in [lambda_function.py](lambda_function.py).

---

## Questions

1. Describe, step by step, what happens from the moment you click **Upload** until the log line appears in CloudWatch. Name each AWS service involved.
2. Why was the trigger limited to **PUT** events? What would happen with **All object create events**?
3. The function uses `LabRole`. Which two permissions does this role need for the function to work?
4. You never started or stopped a server in this lab. Who runs your code, and what do you pay for?

### Answers

1. I upload a file to **S3** → S3 triggers **Lambda** with the bucket and file name → Lambda runs with **IAM** `LabRole`, moves the file into its type folder and counts the files → the `print()` output appears in **CloudWatch Logs**.
2. The function copies the file to a new folder, and a copy also counts as a "create" event. With **All object create events**, that copy would trigger the function again and cause a loop. More runs means more cost, and files could get lost.
3. **S3 access** (get, copy, delete and list objects in the bucket) and **CloudWatch Logs access** (write logs).
4. AWS runs the code (serverless). I pay only for the **number of requests** and the **run time** (GB-seconds), not for idle servers.

## Problems and how I solved them (optional)

## AI note (optional)

One suggestion an AI tool gave you and how you checked it.

## Clean up

- [x] Lambda function deleted.
- [x] S3 bucket emptied and deleted.