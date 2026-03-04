# 🛒 Instacart Consumer Purchase Behavior & Retention Analysis

## 📌 Project Overview

This project analyzes customer purchasing behavior using the **Instacart Market Basket Analysis** dataset from Kaggle.

The goal of this analysis is to:
- Understand customer ordering patterns
- Identify peak activity times
- Analyze product demand
- Detect potential churn risk
- Generate actionable business insights

This project focuses on turning raw transactional data into meaningful business strategies.

---

## 📂 Dataset Information

- Dataset Name: Instacart Market Basket Analysis
- Source: Kaggle
- Total Records: 3.4+ million grocery orders
- Data Includes:
  - Orders
  - Products
  - Departments
  - Aisles
  - Order timing information
  - Days since prior order

🔗 Dataset Link:  
https://www.kaggle.com/c/instacart-market-basket-analysis

⚠️ Note:  
Due to GitHub file size limitations, raw dataset files are NOT uploaded to this repository.  
You can download the dataset directly from Kaggle using the link above.

---

## 🧹 Data Cleaning Steps

1. Removed unnecessary columns.
2. Checked for NULL values in `days_since_prior_order`.
3. Handled missing values (first order has NULL prior days).
4. Verified unique customer (`user_id`) records.
5. Ensured correct joins between:
   - orders
   - order_products
   - products
   - aisles
   - departments
6. Standardized column formats for analysis.

---

## 📊 Business Questions Explored

### 1️⃣ Who are the customers with the most orders?
- Identified users with highest order frequency.
- These users represent loyal customers.

**Business Insight:**
High-frequency users can be offered:
- Loyalty rewards
- Discount vouchers
- Early access offers

---

### 2️⃣ On which day of the week are customers most active?

Found highest active users on:
- Monday
- Friday

**Business Strategy:**
- Run promotional campaigns on these days.
- Launch limited-time offers.
- Increase ad spend during high-traffic days.

---

### 3️⃣ What are the most active shopping hours?

Peak shopping hours observed:
- 9 AM – 11 AM
- 1 PM – 2 PM

**Customer Behavior Insight:**
Customers prefer:
- Morning shopping
- Early afternoon shopping

**Business Strategy:**
- Send push notifications during peak hours.
- Run flash sales.
- Optimize delivery scheduling.

---

### 4️⃣ Which departments have the highest product orders?

Identified top-performing departments.

**Business Strategy:**
- Maintain higher inventory for high-demand departments.
- Optimize warehouse stocking.
- Use this data for supplier negotiations.

---

### 5️⃣ Customer Churn Risk Analysis

Churn detection logic used:

- Calculated average `days_since_prior_order` per user.
- Compared latest order gap with historical average.
- If latest gap is significantly higher than average → customer marked as "Risky".

Basic Formula Used:

Churn Risk = Latest Gap / Average Gap

If:
- Ratio < 1 → Active
- Ratio > 1.5 → Risky
- Ratio > 2 → High Risk

**Business Insight:**
It is more cost-effective to retain existing customers than acquire new ones.
Early churn detection allows:
- Targeted email campaigns
- Personalized offers
- Retention coupons

---

## 🧠 Key Learnings

- Customer behavior changes over time.
- Order frequency is a strong retention indicator.
- Small changes in purchase gap can signal churn risk.
- Marketing timing should align with peak user activity.
- Inventory decisions should be data-driven.

---

## 🛠 Tools & Technologies Used

- SQL (PostgreSQL/MySQL compatible queries)
- Aggregations & Window Functions
- Business Logic Modeling
- Exploratory Data Analysis

---

## 🚀 Business Value Generated

This analysis helps businesses:

- Improve customer retention
- Optimize marketing timing
- Reduce churn
- Manage inventory efficiently
- Identify loyal customers

---

## 📎 Future Improvements

- Apply predictive modeling for churn detection.
- Build dashboard using Power BI / Tableau.
- Implement customer segmentation (RFM analysis).
- Add machine learning classification model.

---

## 👤 Author

Bhakti Bhosale  
Aspiring Data Analyst | SQL Enthusiast | Business-Focused Analyst
