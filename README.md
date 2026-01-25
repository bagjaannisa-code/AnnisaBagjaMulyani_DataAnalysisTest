# AnnisaBagjaMulyani_DataAnalysisTest

Link GitHub https://github.com/bagjaannisa-code/AnnisaBagjaMulyani_DataAnalysisTest/tree/main

**Documentation of PostgreSQL Queries, Power BI Dashboard, and Insights**

**PostgreSQL Query Documentation**

1. Description

  Queries were executed to monitor stock sales across various platforms and brokers to extract the following information:
  
   a. All transactions from Platform A
   
   b. The number of transactions handled by each broker
   
   c. The total trade value per platform
   
   d. Detailed transaction table from all platforms

2. Data Source Information

   The stock.sql database consists of the following tables:

   a. brokers: broker id, dan broker name

   b. transaction gateway: gateway id, external txn id, platform code, broker id, transaction date

   c. platform a transactions: txn id, stock code, qty, price

   d. platform b transactions: transaction ref, symbol, volume, amount

   e. platform c transaction: id, ticker, shares, trade value

   The Transaction Gateway table serves as the primary table, functioning as a central hub connected to all other tables.

   - Brokers Table: Linked via broker id.
   - Platform A: Linked via txn id to the external txn id
   - Platform B: Linked via transactions ref to the external txn id 
   - Platform C: Linked via id to the external txn id

3. Technical Query Logic

   a. Task 1: Platform A Details

   Combined platform a transactions, transaction gateway, and brokers using JOIN clauses. Linked via txn id to external id and broker id.

   b. Task 2: Broker Performance:

   Used JOIN between brokers and transaction gateway with a COUNT aggregation on broker id.
   
   c. Task 3: Total trade value per platform

    Utilized UNION ALL to standardize columns (Price, Amount, Trade Value) into a single "Total Trade" column, then applied SUM grouped by platform_name.

   d. Task 5: Detailed transaction table

  Standardize the columns from all platforms (A, B, and C) into a single unified view. Then, enrich this data by linking it with broker names and transaction dates using JOIN clauses.

  Standardized all platforms into one view using UNION ALL:
  
  - txn_id, transaction ref, dan id into a sigle transaction id column.
  - stock code, symbol, dan ticker into stok code column
  - qty, volume, shares into volume column
  - price, amount, trade value into trade value column
  
  Detail output: transaction id, platform, stock code, volume, trade value, broker name, dan transaction date.

**Dashboard menggunakan Power BI**

1. Description

   The dashboard provides an interactive visualization to monitor:

   - Broker Performance: Identifying brokers with the highest sales volume.
   - Top Platforms: Comparing total trade value across platforms.
   - Daily Trends: Identifying sales stability and specific dates of peak or low activity.
   - Investor Interest: Analyzing the detailed transaction table to see which stocks are most in demand.

2. Process

  a. Data Connection: Power BI is connected directly to the PostgreSQL stock.sql database.

  b. Data Modeling: Established relationships between the gateway and platform/broker tables.

  c. Membuat dashboard yang interaktif:
  
    - Column Chart: Total transactions per Broker (Metric: COUNT gateway id, dimension: broker id).
    - Column Chart: Total trade value per Platform (Metric: SUM price (platform A), amount (platform B), trade value (platform C) ).
    - Line Chart: Daily transaction count (Dimension: transaction date).
    - Table: Detailed transaction using the UNION ALL logic from all table platforms.

Interactivity: Slicers added for Broker Name, Platform, and Transaction Date.

![alt text](https://github.com/bagjaannisa-code/AnnisaBagjaMulyani_DataAnalysisTest/blob/main/SALES%20DASHBOARD.png?raw=true)

**Insight**

- Broker 1 handled the bulk of the operations (50% of total transactions), highlighting a central reliance on a single broker.
- Platform B emerged as the market leader by total trade value (2.1M). While volume varies across stocks, the high individual transaction values on Platform C suggest a trend toward fewer but larger trades.
- Between January 1st and 4th, trading activity remained stable, averaging 2–3 transactions daily. 
- BBCA served as the primary driver for high-value trades.  
- Optimize sales performance across other brokers and Platform A, with a specific focus on BBCA stock sales.
