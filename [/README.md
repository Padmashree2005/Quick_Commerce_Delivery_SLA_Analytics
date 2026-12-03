#  Quick-Commerce Delivery SLA & Operations Analytics

##  Business Problem
Quick-commerce platforms (like Zepto & Blinkit) operate on strict 30-minute delivery promises (SLAs). Frequent delivery delays lead to customer churn and direct revenue leakage through apology coupons and refunds. 

This end-to-end data analytics project analyzes **43,862 hyper-local delivery orders** to uncover operational bottlenecks, quantify financial loss, and recommend data-backed routing and dark-store strategies.

---

##  Tech Stack
* **Python (Pandas, NumPy):** Data cleaning, outlier removal, midnight-crossover time normalization, and **Haversine GPS distance** engineering.
* **SQL (SQLite):** Multi-dimensional root-cause querying across distance zones, traffic density, weather conditions, and vehicle types.
* **Power BI & DAX:** 2-page interactive executive dashboard featuring custom DAX KPIs and actionable recommendations.

---

##  Key Findings & Financial Impact
* **Overall SLA Breach Rate:** **29.83%** of orders (13,084 deliveries) exceeded the 30-minute SLA target.
* **Estimated Revenue Leakage:** Assuming an average ₹50–₹100 apology coupon per delayed order, SLA breaches resulted in **₹6.54L – ₹1.3M** in direct operational loss.
* **Distance Decay Spike:** Orders beyond **8–10 km** experienced a sharp jump in SLA breach rates compared to hyper-local (<4 km) deliveries.
* **External Bottlenecks:** High traffic density (`Jam`) combined with adverse weather (`Fog`, `Stormy`) drove the highest delay concentrations.

---

## Power BI Dashboard Preview

### 1. Executive Overview
![Executive Overview](01_dashboard_one.png)

### 2. Root Cause Analysis & Strategic Recommendations
![Root Cause Analysis](02_dashboard_two.png)

### 3. SQL Business Query Execution
![SQL Analysis](03_sql_analysis.png)

---

##  Strategic Recommendations
1. **Cap Delivery Radius at 8 km:** Restrict standard 30-minute promises to an 8 km radius and deploy micro-dark stores in high-breach outer zones (projected to cut SLA breaches by **~15%**).
2. **Peak Traffic & Weather Surge Routing:** Pre-allocate Electric Scooters/Motorcycles with peak-hour rider incentives during `Jam` and `Fog` conditions.
3. **Dynamic SLA Buffer:** Implement a 35-minute dynamic ETA buffer during severe weather to manage customer expectations and reduce coupon leakage.

---

## Repository Structure
* `Quick_commerce_data_cleaning.ipynb` — Python data preprocessing & Haversine distance calculation.
* `cleaned_delivery_data.csv` — Cleaned dataset (43,862 records).
* `Quick_commerce_sla_analysis.sql` — Business SQL queries for root-cause analysis.
* `Quick_Commerce_SLA_Dashboard.pbix` — Interactive Power BI report file.
