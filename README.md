# superstore-sales-analysis
Sales analysis and interactive dashboard on the Superstore dataset using Python, SQL and Power BI
## Dataset
Sample Superstore sales data (9,994 orders, 2014-2017) from Kaggle.

## Business Questions
1. Which regions and categories generate the most profit?
2. Does a higher discount reduce profit?
3. Who are the top 10 customers and top 10 products?
4. How do sales and profit change month by month and year by year?
5. Which sub-categories sell a lot but lose money?
6. Which shipping mode is used most, and how long does delivery take?

## Tools
Python (Pandas, Matplotlib, Seaborn), SQL, Power BI, Git/GitHub

## Dashboard
![Dashboard](images/dashboard.png)

## Answers to the Business Questions
1. **Regions and categories by profit:** West earns the most profit ($108K, 14.9% margin) and Central the least margin (7.9%). By category, Technology ($145K) and Office Supplies ($122K) earn the most, while Furniture earns only $18K on $742K of sales.
2. **Discount and profit:** Orders with discounts up to 20% are profitable ($421K combined). Above 20%, orders lose money: about -$135K across 1,393 orders.
3. **Top customers and products:** Sean Miller is the top customer by sales ($25K) but made a loss of about $2K. Tamara Chand is the best balance, with $19K in sales and $9K profit. The top product by sales is the Canon imageCLASS 2200 Advanced Copier ($61.6K sales, $25.2K profit).
4. **Sales trend by month and year:** Sales grew from $484K in 2014 to $733K in 2017, with a small dip in 2015. November and December are the biggest months; January and February are the weakest.
5. **Sub-categories that lose money:** Tables (-$17.7K), Bookcases (-$3.5K) and Supplies (-$1.2K). The Tables loss comes from discounts of 30% and above; at full price Tables earn +$13.3K.
6. **Shipping and delivery time:** Standard Class is used most (5,968 of 9,994 order lines) and takes about 5 days. Average delivery across all orders is about 4 days.

## Recommendations

- Cap discounts at 20%, because orders above that lose money overall.
- Review Furniture pricing, especially Tables and Bookcases, which drag down an otherwise high-sales category.
- Check discounting in the Central region. Its average discount is about 24% against about 11% in West, which explains its low margin.
