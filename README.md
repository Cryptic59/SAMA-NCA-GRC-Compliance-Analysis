# SAMA-NCA-GRC-Compliance-Analysis
# SAMA CSF & NCA ECC-2:2024 GRC Compliance Gap Analysis (MySQL + Power BI)

## 📌 Executive Overview
A Governance, Risk, and Compliance (GRC) assessment evaluating **32 core cybersecurity controls** mapped against Saudi Arabia's two primary regulatory frameworks: the **National Cybersecurity Authority Essential Cybersecurity Controls (NCA ECC-2:2024)** and the **Saudi Central Bank Cyber Security Framework (SAMA CSF)**.

## 🛠️ Tools & Frameworks
* **Regulatory Frameworks:** NCA ECC-2:2024, SAMA CSF (Maturity Level 3 Benchmark)
* **Database & Compliance Queries:** MySQL (`SUM` conditional aggregations, gap filtering, department accountability)
* **Executive Reporting:** Microsoft Power BI Desktop

## 📊 GRC Compliance Dashboard
![SAMA and NCA GRC Dashboard](grc%20dashboard%20comp.png)


## 🔍 Key Audit & Compliance Insights
1. **Maturity Gap vs. SAMA Benchmark:** Across 32 audited controls, average current maturity stands at **2.50** against a target benchmark of **3.44** (below SAMA's mandatory Maturity Level 3 baseline).
2. **Critical & High-Risk Exposure:** Identified **18.75% Critical** and **25.0% High-risk** gaps requiring immediate remediation—most notably in *Penetration Testing*, *DLP & Encryption*, *Incident Response*, *Cloud KSA Residency*, and *Independent Audits*.
3. **Domain Readiness:** *Leadership & Governance* showed the highest implementation maturity, whereas *Cybersecurity Defense* and *Third-Party / Cloud Security* contained the majority of unimplemented controls.

## 📂 Repository Files
* `grc_gap_analysis.sql` – MySQL queries calculating compliance rates, maturity averages, and critical audit gaps.
* `sama_nca_compliance.csv` – Structured control assessment dataset covering NCA ECC-2:2024 and SAMA CSF domains.
* `grc_dashboard.png` – Interactive 8-visual Power BI executive GRC dashboard.
