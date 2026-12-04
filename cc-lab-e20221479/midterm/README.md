# Midterm Practical Exam — Variant 11 (Two-Tier Canteen Menu: Web Server and Private RDS)

- **Student name:** LIM Kity
- **Student ID:** e20221479
- **Learner Lab user name:** Lim_Kity
- **Date completed:** 04/12/2026

## 1. VPC, Route Tables & DB Subnet Group
![shop-vpc subnets and the private route table](images/01-shop-vpc-db-routes.png)

## 2. Security Group Chaining
![shopdb-sg allows 3306 from shopweb-sg only](images/02-shopdb-sg-inbound.png)

## 3. Private RDS MySQL
![shop-db connectivity](images/03-shop-db-connectivity.png)
![shop-db configuration](images/04-shop-db-configuration.png)
![Endpoint resolves to a private address](images/05-endpoint-private-dns.png)

## 4. Locked Credentials
![db.cnf root-only and the query](images/06-credentials-locked.png)

## 5. Menu Page from the Database
![menu.html with 4 dishes](images/07-menu-page.png)
![5th dish appears after re-rendering](images/08-new-dish-live.png)

## 6. README Question
**Why shop-web can reach 10.85.x.x and your laptop cannot (1–3 sentences):**
- shop-web is inside shop-vpc, so the VPC's local route reaches shop-db, and shopdb-sg allows port 3306 from shopweb-sg. My laptop is on the internet, where 10.85.x.x private addresses are not routed and shop-db-rt has no internet gateway, so DNS gives the private IP but there is no path to it.

## Clean-Up Confirmation
- [x] `shop-db` (no final snapshot), `shop-web`, `shop-db-subnets`, `shopdb-sg`, `shopweb-sg`, `shop-igw`, and `shop-vpc` deleted.