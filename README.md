# 🍕 Pizzamania: Pizza Sales & Menu Performance Analysis

> **$818K in revenue from 21,350 orders. When do customers order, and which pizzas earn the money?**

An end-to-end analysis of one year (2015) of pizza sales using **SQL, Python and Power BI**.

![Executive Summary](images/executive_summary.png)

## 📌 Business Problem
A pizza business needs to know when demand peaks, which items drive revenue and which items are underperforming, so it can plan staff, stock and promotions.

## 📊 Key Numbers
| Metric | Value |
|---|---|
| Total revenue | $817,860 |
| Total orders | 21,350 |
| Pizzas sold | 49,574 |
| Average order value | $38.31 |
| Pizzas per order | 2.32 |
| Average daily revenue | about $2.28K |

## 🔍 Key Findings
| Area | Finding |
|---|---|
| Peak hours | 12:00-13:59 has 23% of orders and 17:00-18:59 has 22% |
| Busiest day | Friday (3,538 orders). Sunday earns the least revenue |
| Months | July is highest (about $72.6K), October lowest (about $64.0K) |
| Categories | Classic 26.9%, Supreme 25.5%, Chicken 24.0%, Veggie 23.7% of revenue |
| Sizes | Large is 38% of pizzas sold; XL and XXL together about 1% |
| Top earners | Thai, Barbecue and California Chicken pizzas |
| Weakest item | Brie Carre (490 sold, about $11.6K) |

## 💡 Recommendations
- Add staff and prepare ingredients ahead of the lunch and evening rushes, especially on Friday.
- Test combo offers between 14:00 and 16:00 and on Sunday.
- Review the price, promotion or place on the menu of the Brie Carre and the XL/XXL sizes.
- Keep the top chicken pizzas in stock and feature them in promotions.

## 📈 Power BI Dashboard
### 1. Executive Summary
Shown at the top: headline figures, monthly trend, top and bottom pizzas, and revenue by category and size.

### 2. Menu Performance
Compares quantity and revenue for each pizza and size.

![Menu Performance](images/menu_performance.png)

### 3. Time Analysis
Shows orders by hour and weekday, and revenue by day and date.

![Time Analysis](images/time_analysis.png)

## 🛠️ Tools and Method
| Tool | What it was used for |
|---|---|
| SQL (MySQL) | 15 business questions using joins, subqueries, CTEs and window functions |
| Python (pandas, matplotlib) | Merging 4 tables (48,620 rows), missing-value check, new columns and charts |
| Power BI | Interactive 3-page dashboard with filters |

## 🗂️ Dataset
| File | Contains |
|---|---|
| `orders.csv` | Order ID, date and time |
| `order_details.csv` | Pizzas and quantity in each order |
| `pizzas.csv` | Size and price |
| `pizza_types.csv` | Name, category and ingredients |

## 📁 Project Structure
```
├── images/                     # Dashboard screenshots
├── data/                       # Place the CSV files here
├── Pizzamania.ipynb            # Python analysis
├── pizza_sales_analysis.sql    # SQL queries
├── requirements.txt
└── README.md
```

## ▶️ How to Run
1. Put the four CSV files in `data/`.
2. **Python:** run `pip install -r requirements.txt`, then open `Pizzamania.ipynb`.
3. **SQL:** import the CSVs into MySQL (name the `orders` date and time columns `order_date` and `order_time`), then run `pizza_sales_analysis.sql`.

## ⚠️ Limitations
The data covers one year and has no cost information, so the results show revenue, not profit. The recommendations are ideas to test.
