# Cloud Lab 9 Submission — Amazon ECS

Copy this template to `cc-lab-YOUR_ID/lab9/README.md` in your own repository. Follow [the instructions](lab9-instruction.md). Put your screenshots in `lab9/images/` and your application files in `lab9/app/`.

- **Student name:** LIM Kity
- **Student ID:** e20221479
- **Learner Lab user name:** Lim Kity
- **Build environment used:** Cloud9 / EC2 instance
- **Date completed:** 26 Dec 2026

---

## 1. Image in ECR

![ECR repository with the latest image](images/01-ecr-image.png)

## 2. Target group health

![Two healthy targets](images/02-target-health.png)

## 3. ECS service

![ecs-demo-service with 2 running tasks](images/03-ecs-service.png)

## 4. Load balancer

![ecs-demo-alb details](images/04-load-balancer.png)

## 5–6. Application in two Availability Zones

![Zone us-east-1a](images/05-app-zone-a.png)

![Zone us-east-1b](images/06-app-zone-b.png)

## Application files

- [app/app.py](app/app.py)
- [app/Dockerfile](app/Dockerfile)

---

## Questions

1. Put these in the order they happen and say what each does: `docker push`, `docker build`, `docker login`, `docker tag`.
2. What is the difference between the ECR **repository**, the ECS **task definition**, a **task** and the ECS **service**?
3. `ecs-task-sg` allows port 5000 only from `alb-sg`. What would happen if you opened `http://<task-public-IP>:5000` directly in your browser? Why is this rule safer than allowing port 5000 from anywhere?
4. Why must the target group use the target type **IP addresses** for Fargate tasks?
5. Stop one of the two tasks in the console (optional). What does the service do, and why?

### Answers

1. I ran them in this order: `docker build`, `docker login`, `docker tag`, `docker push`. `build` makes the image from the Dockerfile. `login` signs Docker in to my ECR registry. `tag` gives the image its ECR address (`518203813111.dkr.ecr.us-east-1.amazonaws.com/ecs-container-repo:latest`). `push` uploads it. Login can also come first, but it must be done before the push.
2. The repository (`ecs-container-repo`) stores the image. The task definition (`ecs-demo-task:1`) describes how to run it: image, CPU, memory, port and roles. A task is one running copy of that definition. The service (`ecs-demo-service`) keeps 2 tasks running and registers them with the load balancer.
3. The page would not load and the browser would time out, because the security group drops traffic that does not come from `alb-sg`. This is safer because users can only enter through the load balancer on port 80, so nobody on the internet can reach the containers directly.
4. With Fargate there is no EC2 instance in my account to register. Each task gets its own network interface and private IP, so the load balancer sends traffic to that IP. My two targets were `172.31.45.94` in us-east-1b and `172.31.22.9` in us-east-1a, both on port 5000.
5. The service starts a new task to replace the stopped one and registers it in the target group, because the desired count is 2 and only 1 is left. Until the new task is healthy, the load balancer uses the other one. My ECS screenshot shows one stopped task in the list, with 2 tasks still running.

## Problems and how I solved them (optional)

## AI note (optional)

One suggestion an AI tool gave you and how you checked it.

## Clean up

- [x] ECS service and cluster deleted.
- [x] Load balancer and target group deleted.
- [x] Cloud9 environment (or EC2 build instance) deleted.
- [x] ECR repository deleted.
- [x] Security groups `ecs-task-sg` and `alb-sg` deleted.