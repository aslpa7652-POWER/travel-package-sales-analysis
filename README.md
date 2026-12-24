# Travel Package Sales Analysis

**Business question:** Which customers buy a travel package, and who should the sales team target?

## Tools
Python (pandas, seaborn) • SQL (MySQL) • Power BI • Excel • PowerPoint

## Dashboards

### Power BI
![Power BI Dashboard](Dashboard%20images/images_powerbi_dashboard.png)

### Excel
![Excel Dashboard](Dashboard%20images/image_excel_dashboard.png.png)

## Project Files
| File | What it is |
|---|---|
| `Row data Travel.csv` | Raw data (4,888 rows, 20 columns) |
| `travel_file.ipynb` | Data cleaning and EDA in Python |
| `cleaned_travel_data (1).csv` | Cleaned data (no missing values) |
| `TRAVEL_DATASET_7_PROJECT.sql` | SQL queries for business questions |
| `travel_data_project_8 fully updated.pbix` | Power BI dashboard |
| `excel/Travel_Dashboard.xlsx` | Excel dashboard (pivot tables, charts, slicers) |
| `travel_project_gamma_finall.pptx` | Project presentation |

## Project Steps
1. **Data cleaning (Python):** filled missing values (median for numbers, most common value for categories), fixed spelling ("Fe Male" → Female, "Unmarried" → Single), converted ProdTaken and OwnCar from 0/1 to No/Yes.
2. **Analysis (SQL):** calculated conversion rate by age, income, passport, marital status, designation, follow-ups and more.
3. **Dashboard (Power BI):** KPI cards, slicers and charts for easy filtering.
4. **Dashboard (Excel):** rebuilt the same dashboard with pivot tables, charts and slicers. Passport is shown as Yes/No instead of 1/0. Results match the Power BI dashboard.

## Key Findings
- Overall conversion rate: **18.8%** (920 of 4,888 customers)
- Age 18-24: **45.1%** conversion (273 customers)
- Income below 20k: **27.3%**
- Passport holders: **34.7%** vs 12.3% without passport
- Executives: **30%**, AVPs: **5.8%**
- 6 follow-ups: **39.7%** conversion (136 customers)
- Best segment: Single + Passport + Executive: **73.8%** (158 of 214)

## Recommendations
- Target the best segment first
- Run a campaign for passport holders
- Set a structured follow-up schedule and test it with an A/B test
- Test new offers for AVP and VP customers

## Limitations
- Follow-ups show a link with sales, not proof of cause.
- Some groups are small (for example age 18-24).
- Some outliers (pitch duration, income, trips) were kept in the data.

## Author  
[Aasif Iqbal](https://www.linkedin.com/in/aasif-iqbal-9a2725276)
