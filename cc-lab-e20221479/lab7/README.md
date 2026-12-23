# Cloud Lab 7 Submission — API Gateway and DynamoDB

Copy this template to `cc-lab-YOUR_ID/lab7/README.md` in your own repository. Follow [the instructions](lab7-instruction.md). Put your screenshots in `lab7/images/` and your three scripts in `lab7/`.

- **Student name:**
- **Student ID:**
- **Learner Lab user name:**
- **Date completed:**

---

## 1. DynamoDB table

![Fruits table](images/01-dynamodb-table.png)

## 2. Table items

![Items in the Fruits table](images/02-dynamodb-items.png)

## 3. REST API resources

![API resources and methods](images/03-api-resources.png)

## 4. GET mapping template

![GET mapping template](images/04-get-mapping-template.png)

## 5. POST /fruit

![POST request](images/05-post-request.png)

## 6. GET /fruit/{name}

![GET request](images/06-get-request.png)

## 7. Stage and Invoke URL

![Stage v1](images/07-stage.png)

## Scripts

- [populate_table.py](populate_table.py)
- [get_fruit.py](get_fruit.py)
- [add_fruit.py](add_fruit.py)

---

## Questions

1. `Apple / Red` and `Apple / Green` are two separate items. Why does DynamoDB accept two items with the same `Name`?
2. Your API's `GET` method sends a `POST` request to DynamoDB. Explain why.
3. What does a mapping template do? Use your GET template as the example: where does each value come from?
4. What happened when you called `GET /fruit/Apple` **without** the `color` parameter? Why?
5. This API has no server and no Lambda function. Name one advantage and one limit of integrating API Gateway directly with DynamoDB.

### Answers

1. The key is `Name` + `Color` together, so `Apple/Red` and `Apple/Green` are different keys.
2. All DynamoDB API calls (like `GetItem`) are sent as `POST`, no matter what method the user calls.
3. It changes the user's request into the JSON DynamoDB needs: `name` comes from the URL path and `color` comes from the query string.
4. It gave an error, because `color` was empty and `GetItem` needs the full key (`Name` and `Color`).
5. Advantage: no code or server to manage, so it is simple and cheap. Limit: we can't add much logic, like checking input or handling errors well.

## Clean up

- [x] `FruitsAPI` deleted.
- [x] `Fruits` table deleted.