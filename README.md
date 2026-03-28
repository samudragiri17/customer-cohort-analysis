# Customer Cohort Retention & Growth Analysis
### SQL (MySQL) · Power BI · CSV

> Retention drops are visible in averages. Cohort analysis shows you exactly *when* and *who*.

---

## 🧩 Business Problem

Aggregate retention metrics hide the truth. A business can show healthy average retention while silently losing a specific group of customers every single month.

Cohort analysis groups customers by when they first purchased — then tracks how many return in each subsequent month. This reveals not just *that* customers are churning, but *when* in their lifecycle they leave, which cohorts have the highest lifetime value, and where retention investment will have the most impact.

---

## 📊 Dataset

- **Source:** Customer transaction dataset (CSV)
- **Size:** 30,000+ customer transactions
- **Key fields:** Customer_ID · Order_Date · Revenue

---

## ❓ Business Questions Answered

- Of customers acquired in month X, how many returned in months 1, 2, 3+?
- When does the sharpest retention drop-off occur?
- Which acquisition cohorts generate the highest lifetime value?
- How does revenue trend across cohort months?

---

## ⚙️ Approach

### SQL — Data Cleaning & Cohort Construction
```sql
-- Step 1: Identify each customer's acquisition month
SELECT
    Customer_ID,
    MIN(DATE_FORMAT(Order_Date, '%Y-%m')) AS cohort_month
FROM orders
GROUP BY Customer_ID;

-- Step 2: Calculate cohort index (months since acquisition)
SELECT
    Customer_ID,
    cohort_month,
    TIMESTAMPDIFF(MONTH, cohort_month, order_month) AS cohort_index
FROM customer_orders;

-- Step 3: Aggregate retention table
SELECT
    cohort_month,
    cohort_index,
    COUNT(DISTINCT Customer_ID) AS retained_customers
FROM cohort_data
GROUP BY cohort_month, cohort_index;
```

### Power BI — Retention Heatmap & Dashboard
1. Imported aggregated SQL retention table
2. Built cohort retention heatmap showing month-over-month retention %
3. Added revenue contribution by cohort month
4. Created KPI cards and trend visuals for executive summary view

---

## 💡 Key Insights

**1. Month 2–3 is the critical drop-off point.**
Across most cohorts, retention fell sharply between Month 1 and Month 3. This is the highest-risk window — and the highest-value intervention point.

**2. Not all cohorts are equal.**
Certain acquisition cohorts showed significantly higher lifetime value — suggesting that the channel, timing, or campaign that acquired them was more effective. Identifying and replicating those acquisition conditions is the strategic opportunity.

**3. Early churn has compounding revenue impact.**
Customers lost in Month 1–2 represent not just one lost transaction — but the entire lifetime revenue they would have generated. Retention at Month 1 has the highest ROI of any retention investment.

---

## ✅ Recommendations

- Allocate retention budget toward **Month 1–3 interventions** — onboarding sequences, check-in emails, early loyalty offers
- Analyze the acquisition sources of **high-LTV cohorts** and replicate those channels
- Set **cohort retention targets** as a core business KPI alongside overall churn rate
- Build automated cohort reporting to track retention health monthly without manual effort

---

## 🗂️ Repository Structure

```
customer-cohort-analysis/
├── sql/
│   └── cohort_analysis.sql
├── data/
│   └── customer_transactions.csv
├── dashboard/
│   └── cohort_retention_dashboard.pbix
├── screenshots/
│   ├── heatmap.png
│   └── dashboard.png
└── README.md
```

---

## 🛠️ Tools Used

![SQL](https://img.shields.io/badge/SQL-4479A1?style=flat-square&logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=flat-square&logo=powerbi&logoColor=black)

---

## 👤 Author

**Samudra Giri**
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=flat-square&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/samudra-giri-90a5491b7)
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white)](https://github.com/samudragiri17)
