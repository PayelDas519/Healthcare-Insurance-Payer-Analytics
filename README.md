📌 Overview

This project focuses on building an end-to-end analytics solution for a healthcare insurance payer system.
It involves database design, ETL using SQL, and dashboard development in Power BI to analyze claims, providers, members, and diagnosis data.

🧱 Data Architecture

A relational schema was designed with the following tables:

   --- Members – Patient demographics and plan details
   --- Providers – Healthcare provider information
   --- Claims – Core transactional data
   --- Claim_Status – Claim lifecycle tracking
   --- Diagnosis_Codes – Medical diagnosis mapping
   --- Procedure_Codes – Treatment/procedure details

👉 Relationships:

 ---- Claims acts as the fact table
 ---- Other tables act as dimension tables

 ⚙️ ETL Process (SQL)
 
  --- Created database schema using CREATE TABLE with PK/FK constraints
  --- Ensured referential integrity across all entities
  --- Loaded CSV data using BULK INSERT
  --- Cleaned and structured raw data into relational format

  📊 Key KPIs & Analysis
      
      **Claims Metrics**
       
        --Total Claims
        --Total Amount Billed
        --Average Claim Amount
        --Unique Members
      
      **Claim Status Analysis**
       
       -- Approved vs Denied vs Pending claims
       -- Claim distribution by status
      
      **Provider Analysis**
        
        -- Top providers by total billing
        -- Provider-wise claim contribution
      
      **Procedure Analysis**
        
        -- Top 5 high-cost procedures
        -- Cost distribution by procedure

📈 Power BI Dashboard
    
  🔹 Sheet 1: Claims Dashboard
          -- Total claims volume
          -- Total billed amount
          -- Average claim value
    
  Claim status breakdown
  
  🔹 Sheet 2: Provider & Diagnosis Dashboard
          -- Provider performance metrics
          -- Diagnosis and procedure trends
          -- Cost drivers in healthcare      


 💡 Key Insights
       1. Identified high-cost procedures driving overall expenses
       2. Highlighted top-performing providers contributing to revenue
       3. Analyzed claim approval patterns for operational efficiency
       4. Provided visibility into healthcare utilization trends         


🚀 Conclusion

    This project demonstrates how raw healthcare data can be transformed into structured insights using SQL 
    and 
    visualized through Power BI to support data-driven decision-making in insurance systems.
           
            Cost distribution by procedure
