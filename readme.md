## E-Commerce Data Analysis Project
### Overview
This project analyzes e-commerce sales data using PostgreSQL and Power BI, covering sales performance, product analysis and customer segmentation.
### Tools Used

1. PostgreSQL — Data analysis & querying
2. Power BI — Data visualization & dashboard

### Dataset

1. 200 customers
2. 1,000 transactions
3. Data period: 2024

### Key Metrics
1. Revenue $690K
2. Average Order Value $690
3. Total Customers 200
4. Total Transactions 1,000
### Key Insights

1. Sales declined consistently in months 3, 6, and 11, signaling predictable quarterly slowdowns likely tied to post-peak normalization, mid-year resets, and year-end fatigue.

2. Books generated the highest revenue, outperforming all categories and capturing the largest share of total sales value.

3. Home decor ranked last in revenue despite securing second place in units sold, highlighting a lower average price per item.

4. South America generated the highest overall revenue, accounting for the largest share of total sales across all regions.

5. Each region excels in specific categories , revealing targeted geographic strengths and opportunities for tailored marketing strategies.

6. Specific categories like books and clothing attract significantly more one-time buyers compared to others, driving volume but limiting repeat revenue potential.

7. Active wear smartwatches generated the highest revenue across all product categories, dominating total sales value at 17% of overall sales and indicating strong demand for premium fitness tech.

### Recommendations

1. Roll out targeted offers during months 3, 6, and 11 to offset seasonal dips and keep revenue growing steadily.

2. Reduce marketing campaigns for top-performing categories in their strongest regions—like books in South America and clothing in Asia—to reallocate budget toward underperforming areas and maximize overall ROI.

3. Update the pricing strategy and introduce targeted offers for home decor to address its low revenue despite high unit sales, aiming to increase average order value and improve margins.

4. Launch post-purchase nurture campaigns like personalized recommendations or loyalty discounts for books and clothing to convert recent increases in one-time buyers into repeat customers and unlock additional lifetime value.

5. For underperforming products in high-revenue categories like active wear smartwatches, determine if they are new launches needing more marketing or persistent underperformers—compare current sales against 2024 data to decide on promotion, bundling, or discontinuation.


## SQL Analysis Includes
- Month over Month Revenue Growth
- Revenue by Category & Region
- Top 10 Products & Customers
- Product Rank within Category
- Repeat vs One-time Customers
- Inactive Customers Detection
- RFM Segmentation

# Installation

To set up the project, follow these steps:

1. Clone the repository:
```bash
   git clone https://github.com/MarianMoawed/ecommerce_data_analysis.git
```

2. Navigate to the project directory:
```bash
   cd ecommerce_data_analysis
```

3. Set up the database:
   - Open PostgreSQL and create a new database called `ecommerce`
   - Run `schema.sql` to create the tables
   - Run `sample_data.sql` to insert the data

4. Run the analysis:
   - Open `analysis.sql` in pgAdmin and execute the queries

5. Open the dashboard:
   - Open Power BI Desktop
   - Connect to your PostgreSQL database
   - Open the `.pbix` file included in the repository

   
## Dashboard
![Page 1](images/sales&products_overview.png)
![Page 2](images/customer_analysis.png)

## Usage

To run the analysis, execute the following SQL scripts in PostgreSQL:

1. `schema.sql` - to set up the database schema.
2. `analysis.sql` - to perform the data analysis.

After running the scripts, you can visualize the results in Power BI.

## Contributing

Contributions are welcome! Please open an issue or submit a pull request for any improvements or suggestions.

## License

This project is licensed under the MIT License.

