<!-- ===================================================== -->
<!--                 PROJECT HEADER                      -->
<!-- ===================================================== -->

<div align="center">

# BikeStores SQL Data Analysis

### Exploring Retail Sales Through Relational Databases & SQL

<p>
  A data analytics project using SQLite, SQL, and Python to explore
  product performance, customer activity, employee sales, and store operations.
</p>

<br>

<img src="https://img.shields.io/badge/Database-SQLite-003B57?style=for-the-badge&logo=sqlite&logoColor=white">
<img src="https://img.shields.io/badge/Language-SQL-4479A1?style=for-the-badge&logo=postgresql&logoColor=white">
<img src="https://img.shields.io/badge/Language-Python-3776AB?style=for-the-badge&logo=python&logoColor=white">
<img src="https://img.shields.io/badge/Environment-Google%20Colab-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white">
<img src="https://img.shields.io/badge/IDE-DBeaver-382923?style=for-the-badge">

</div>

---

<!-- ===================================================== -->
<!--                   NAVIGATION                         -->
<!-- ===================================================== -->

<div align="center">

| [ Overview](#-project-overview) | [ Goals](#-project-goals) | [Database](#️-database-structure) |
|:---:|:---:|:---:|
| [ Analysis](#-sql-analysis) | [ Insights](#-key-business-insights) | [ Tools](#️-tools--technologies) |

</div>

---

<!-- ===================================================== -->
<!--                 PROJECT OVERVIEW                     -->
<!-- ===================================================== -->

<h2> Project Overview</h2>

The **BikeStores SQL Data Analysis Project** explores a relational retail database containing information about customers, products, orders, employees, stores, and inventory.

Using SQL and SQLite, this project examines business performance and extracts meaningful insights from transactional sales data.

The project emphasizes practical SQL development, relational database design, and business-focused data analysis.

<table>
<tr>
<td align="center" width="33%">
<h2>9</h2>
<b>Database Tables</b>
</td>
<td align="center" width="33%">
<h2>11</h2>
<b>Foreign Key Relationships</b>
</td>
<td align="center" width="33%">
<h2>SQL</h2>
<b>Data Analysis</b>
</td>
</tr>
</table>

---

<!-- ===================================================== -->
<!--                   PROJECT GOALS                      -->
<!-- ===================================================== -->

<h2> Project Goals</h2>

<table>
<tr>
<td width="50%" valign="top">

<h3>🗄️ Database Development</h3>

- Import original BikeStores CSV datasets.
- Build a relational SQLite database.
- Establish primary and foreign keys.
- Understand table relationships and database design.

</td>
<td width="50%" valign="top">

<h3> Business Analysis</h3>

- Analyze product sales and revenue.
- Evaluate employee performance.
- Compare store performance.
- Explore customer purchasing behavior.

</td>
</tr>
<tr>
<td width="50%" valign="top">

<h3>💻 SQL Development</h3>

- Practice multi-table JOINs.
- Use aggregate functions.
- Develop subqueries and CTEs.
- Apply filtering and sorting.
- Calculate discounted sales revenue.

</td>
<td width="50%" valign="top">

<h3>Business Insights</h3>

- Identify top-selling products.
- Determine revenue contributors.
- Compare sales across locations.
- Translate data into business findings.

</td>
</tr>
</table>

---

<!-- ===================================================== -->
<!--                 DATABASE STRUCTURE                   -->
<!-- ===================================================== -->

<h2> Database Structure</h2>

The BikeStores database consists of nine interconnected tables organized around retail transactions, product information, customer records, and store operations.  The dataset was located on kaggle.com and was not organized into a database upon retrieval. 

<h3> Database Tables</h3>

<table>
<thead>
<tr>
<th>Table</th>
<th>Description</th>
<th>Primary Key</th>
</tr>
</thead>
<tbody>
<tr><td><code>customers</code></td><td>Customer contact information</td><td>customer_id</td></tr>
<tr><td><code>orders</code></td><td>Customer orders and transaction details</td><td>order_id</td></tr>
<tr><td><code>order_items</code></td><td>Products, quantities, prices, and discounts</td><td>order_id + item_id</td></tr>
<tr><td><code>products</code></td><td>Product names, prices, brands, and categories</td><td>product_id</td></tr>
<tr><td><code>brands</code></td><td>Product brand information</td><td>brand_id</td></tr>
<tr><td><code>categories</code></td><td>Product category information</td><td>category_id</td></tr>
<tr><td><code>stocks</code></td><td>Inventory quantities by store and product</td><td>store_id + product_id</td></tr>
<tr><td><code>stores</code></td><td>Store names and locations</td><td>store_id</td></tr>
<tr><td><code>staffs</code></td><td>Employee and management information</td><td>staff_id</td></tr>
</tbody>
</table>

<h3>🔗 Entity Relationship Diagram (ERD)</h3>

The following diagram illustrates the primary and foreign key relationships between the database tables.

<div align="center">

<h3>Entity Relationship Diagram (ERD)</h3>

<p align="center">
  <img src="./relational_diagram.JPG"
       alt="BikeStores Relational Database Diagram"
       width="900">
</p>

<h3>Relationship Summary</h3>

| Relationship | Connection |
|:---|:---|
| Customers → Orders | One-to-Many |
| Stores → Orders | One-to-Many |
| Staffs → Orders | One-to-Many |
| Stores → Staffs | One-to-Many |
| Staffs → Staffs | Self-referencing management relationship |
| Orders → Order Items | One-to-Many |
| Products → Order Items | One-to-Many |
| Brands → Products | One-to-Many |
| Categories → Products | One-to-Many |
| Stores → Stocks | One-to-Many |
| Products → Stocks | One-to-Many |

**Composite Primary Keys:**
- `order_items`: order_id + item_id
- `stocks`: store_id + product_id

---

<!-- ===================================================== -->
<!--                    SQL ANALYSIS                      -->
<!-- ===================================================== -->

<h2>SQL Analysis</h2>

The project explores several business questions using SQL queries and relational data analysis.

<details>
<summary><b>🚲 01. Product Sales Analysis</b></summary>

**Objective:** Identify the products generating the greatest sales volume and revenue.

Analysis includes:
- Total units sold by product.
- Total discounted revenue by product.
- Best-performing products by sales volume.
- Revenue comparisons across products.

**SQL Concepts:**

`JOIN` · `SUM()` · `COUNT()` · `GROUP BY` · `ORDER BY` · `ROUND()`

</details>

<details>
<summary><b>👥 02. Employee Sales Performance</b></summary>

**Objective:** Evaluate employee performance based on total sales revenue.

Analysis includes:
- Total sales by employee.
- Employee sales rankings.
- Sales performance by store.
- Revenue comparisons across employees.

**SQL Concepts:**

`JOIN` · `SUM()` · `GROUP BY` · `CTEs` · String Concatenation

</details>

<details>
<summary><b> 03. Store Performance Analysis</b></summary>

**Objective:** Compare sales performance across store locations.

Analysis includes:
- Sales by state.
- Average order value.
- Average discount information.
- Store performance comparisons.
- Staff performance comparisons
- Product sales information for 2018

**SQL Concepts:**

JOIN · SUM() · COUNT() · AVG() · Aggregate Functions · GROUP BY · ORDER BY · ROUND()· CTEs
---

<!-- ===================================================== -->
<!--             ANALYSIS JOURNEY & FINDINGS               -->
<!-- ===================================================== -->

**Simple query**

I started with a query that showed there were only 3 stores, one each in 3 separate states. It also showed that all the customers resided in those same states. This surprised me as I was expecting to see additional customers outside of the states with stores in them. 

After processing the initial results, I queried them on a much simpler search each to confirm nothing was left out.

Those two queries are shown below my initial query. This was to confirm that the data was not being filtered out by my initial script. 

**Query 1 — Store locations**

<p align="center">
  <img src="store%20and%20customer%20state%20location%20script.JPG"
       alt="Store and Customer State Locations"
       width="850">
</p>

**Query 2 — Customer locations**

Both returned the following states:

| **CA** | **NY** | **TX** |
|:---:|:---:|:---:|
| **California** | **New York** | **Texas** |

They both returned California, New York, and Texas as the only states with stores or customers in them. 

This is useful because it can tell us that all of our income is concentrated on our stores. This means that we could run a business analysis to explore the feasibility of expanding to online sale options in addition to our stores. 

---

###  Store Performance Comparison

It is also important for the next figures. We need to keep in mind that our New York store does between **4 to 5 times the transactions** than the other two stores.

We can look into what is driving that difference while also seeing how the average sale at each store compares.

For the comparison of the average sales I used the following query:

<p align="center">
  <img src="./average%20sale%20per%20store%20script.JPG"
       alt="Average Sale Per Store SQL Query"
       width="850">
</p>


this returns a table  that shows all of the stores have similar average sales, with New York having a marginally higher discount amount per sale of 10 dollars. 

<p align="center">
  <img src="./average%20sale%20table.JPG"
       alt="Average Sale Table Results"
       width="850">
</p>

---

###  Final SQL Query Selections

In the end the 5 query choices where as follows. NOTE-this is with a few confirmational side queries mixed in.

<details open>
<summary><strong>01. Geographic Locations and Store Activity</strong></summary>

State locations of stores and customers and the number of orders associated with each state and number of employees.

</details>
<p align="center">
  <img src="store%20and%20customer%20state%20location%20script.JPG"
       alt="Store and Customer State Locations"
       width="850">
</p>
<details open>
<summary><strong>02. Total Discounts</strong></summary>

Total discount over all locations and all 3 years.

</details>
<p align="center">
  <img src="./combined%20discounts%203%20years%20script.JPG"
       alt="Combined Discounts Over Three Years SQL Query"
       width="850">
</p>


  <img src="./total%20discounted%20table.JPG"
       alt="Total Discounted Table"
       width="850">
</p>

This information shows that we are actually seeing fairly high amounts of discounts being accumulated over the 3 years of data we have. Expanding from here I decided I would want to see how the discount value broke down per state. 



___



<details open>
<summary><strong>03. Average Sales and Discount Analysis</strong></summary>

Average sale information based on state. Including sale price, discount info ie: min, max, avg, and the discounted sale information.

</details>
<p align="center">
  <img src="discount%20details%20based%20on%20state%20script.JPG"
       alt="Discount Details Based on State"
       width="850">
</p>

<p align="center">
  <img src="./total%20discounted%20by%20state%20table.JPG"
       alt="Total Discounted by State Table"
       width="850">
</p>

when we divide the discounts by state we can see that New York has the lions share of the discounts. This is possibly in line with the fact that it also has the majority of the sales but it may be worthwhile to dig deeper in into the statistics and see if they are are giving more discounts per sale and if that is driving their performance. As we saw in the table in the previous section New York does do 10 dollars more of discounts on average.

___
<details open>
<summary><strong>04. Staff Sales Performance</strong></summary>

Name, state, and total sold amount for each of the staff.

</details>
<p align="center">
  <img src="staff%20order%20revenue%20table%20script.JPG"
       alt="Staff Order Revenue"
       width="850">
</p>

<p align="center">
  <img src="./Staff%20orders%20table.JPG"
       alt="Staff Orders Table"
       width="850">
</p>
I was surprised to see that there are only 6 employees listed with sales, but then it made more sense after reviewing the data and parsing out that there are 10 total employees and the other 4 are management.  
___
<details open>
<summary><strong>05. Product Sales Analysis — 2018</strong></summary>

Products sold sorted by quantity and total revenue after discounts for the year 2018.

</details>
<p align="center">
  <img src="2018%20item%20sales%20and%20post%20discount%20revenue%20script.JPG"
       alt="2018 Item Sales and Post Discount Revenue"
       width="850">
</p>

<p align="center">
  <img src="./2018%20product%20revenue%20table.JPG"
       alt="2018 Product Revenue Table"
       width="850">
</p>
This table ends up with 300 entries and it shows that there is a not a specific item that is being sold in high quantities or generating significantly more revenue than other items.  
___

<!-- ===================================================== -->
<!--                 KEY BUSINESS INSIGHTS                 -->
<!-- ===================================================== -->

##  Key Business Insights

This section will document the findings discovered through SQL analysis.

<table>
<thead>
<tr>
<th>Business Question</th>
<th>Finding</th>
</tr>
</thead>
<tbody>
<tr>
<td>Which products generate the most revenue?</td>
<td><i>To be determined</i></td>
</tr>
<tr>
<td>Which products sell the most units?</td>
<td><i>To be determined</i></td>
</tr>
<tr>
<td>Which employees generate the most revenue?</td>
<td><i>To be determined</i></td>
</tr>
<tr>
<td>Which store locations perform best?</td>
<td><i>To be determined</i></td>
</tr>
<tr>
<td>Which customers place the most orders?</td>
<td><i>To be determined</i></td>
</tr>
<tr>
<td>Which products have the lowest inventory?</td>
<td><i>To be determined</i></td>
</tr>
</tbody>
</table>

---

<!-- ===================================================== -->
<!--                 TOOLS & TECHNOLOGIES                  -->
<!-- ===================================================== -->

<h2> Tools & Technologies</h2>

<div align="center">

| Tool | Purpose |
|:---|:---|
| **SQLite** | Relational database management |
| **SQL** | Data querying and analysis |
| **Python** | CSV processing and
