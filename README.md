<<<<<<< HEAD
# Retail Sales Analysis

A portfolio project analyzing 3,000 synthetic retail transactions using Python, SQL, Excel, and Power BI. The analysis covers revenue, order volume, product performance, regional performance, and customer activity.

> This dataset is synthetic and is intended for analysis practice. It is not actual company data.

## Key Results

| Metric | Value |
|---|---:|
| Total revenue | INR 97,432,595.65 |
| Total orders | 3,000 |
| Average order value | INR 32,477.53 |
| Units sold | 8,921 |

Additional insights are documented in [reports/final_report.md](reports/final_report.md).

## Project Structure

```text
Retail_Sales_Analysis/
|-- dataset/
|   |-- raw/                    Raw transaction data
|   `-- cleaned/                Cleaned transaction data
|-- notebooks/
|   `-- retail_sales.ipynb      Python data analysis notebook
|-- sql/
|   |-- retail_analysis.sql     Revenue and performance queries
|   `-- retail_sales.db         SQLite database
|-- report/
|   |-- Customer_Performance.xlsx
|   |-- Data_Quality_Audit.xlsx
|   `-- KPI_Report.xlsx
|-- powerbi/
|   `-- dashboard_build_guide.md
|-- presentation/
|   `-- retail_sales_project_presentation.pptx
|-- reports/
|   |-- final_report.md
|   `-- day_by_day_plan.md
`-- requirements.txt
```

## Dataset

The raw data contains 3,000 transactions from 2023-01-01 to 2025-12-31. The main fields are:

- `order_id`
- `order_date`
- `customer_id`
- `product_id`
- `product_name`
- `category`
- `region`
- `quantity`
- `unit_price`
- `discount`
- `sales_amount`

The cleaned dataset standardizes missing region and category values, validates dates and numeric fields, removes confirmed duplicate order IDs, and recalculates sales amounts where applicable.

## Tools and Technologies

- Python
- Pandas and NumPy
- Matplotlib and Seaborn
- Jupyter Notebook
- SQLite
- Microsoft Excel
- Power BI

## Setup

1. Open a terminal in the project directory.
2. Create and activate a Python virtual environment:

```powershell
py -3 -m venv .venv
.venv\Scripts\Activate.ps1
```

3. Install the dependencies:

```powershell
pip install -r requirements.txt
```

4. Start Jupyter:

```powershell
jupyter notebook
```

Open `notebooks/retail_sales.ipynb`.

## Running the SQL Analysis

The SQL script is located at `sql/retail_analysis.sql` and is designed for SQLite.

```powershell
py -3 -c "import sqlite3, pathlib, re; db=r'sql\retail_sales.db'; sql=pathlib.Path(r'sql\retail_analysis.sql').read_text(); sql=re.sub(r'(?m)^\s*#.*(?:\n|$)', '', sql); con=sqlite3.connect(db); cur=con.cursor();\nfor statement in [p.strip() for p in sql.split(';') if p.strip()]:\n cur.execute(statement); rows=cur.fetchall(); cols=[d[0] for d in cur.description] if cur.description else []; print(' | '.join(cols)); [print(' | '.join('' if v is None else str(v) for v in row)) for row in rows]"
```

The queries calculate:

- Total revenue
- Total distinct orders
- Monthly revenue
- Revenue by category
- Top 10 products
- Revenue by region

## Power BI Dashboard

See [powerbi/dashboard_build_guide.md](powerbi/dashboard_build_guide.md) for the data import steps, DAX measures, visual layout, and validation guidance.

## Deliverables

- Cleaned and raw CSV datasets
- Jupyter Notebook analysis
- SQLite database and SQL queries
- Excel KPI, customer, and data-quality reports
- Power BI dashboard build guide
- Project presentation
- Final project report

## Analysis Recommendations

1. Prioritize the highest-revenue products for inventory and promotion planning.
2. Monitor monthly revenue together with order volume.
3. Compare regional revenue with order counts before allocating sales resources.
4. Segment customers by revenue and purchase frequency for retention planning.
5. Reconcile dashboard metrics against Python, SQL, and Excel outputs.

## Limitations

The dataset does not include cost, profit, returns, or verified customer demographics. Therefore, profitability and causal customer conclusions cannot be supported by this analysis.
=======
# Retail_Sales_Analysis
A portfolio project analyzing 3,000 synthetic retail transactions using Python, SQL, Excel, and Power BI. The analysis covers revenue, order volume, product performance, regional performance, and customer activity.
>>>>>>> 24d78bb46029759a67c114a2e12970ce915967e8
