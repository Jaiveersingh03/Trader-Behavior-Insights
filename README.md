🎯 Project Objective

The goal is to analyze how market psychology influences trader performance. Specifically, do traders perform better during "Fear" or "Greed"? Does leverage increase during periods of high sentiment? The ultimate goal is to provide data-backed "Rules of Thumb" for trading strategies.

📊 The Datasets

Bitcoin Market Sentiment: Daily classification of market sentiment (Fear vs. Greed).
Historical Trader Data (Hyperliquid): Granular execution data including account IDs, symbols, side (Long/Short), leverage, and Closed PnL.

🛠️ Key Analysis Features

Data Alignment: Merging high-frequency trade data with daily sentiment indices.
Behavioral Clustering: Grouping traders into archetypes based on their reaction to market sentiment.
PnL Attribution: Analyzing average profit/loss during Fear vs. Greed cycles.
Leverage Analysis: Investigating if traders tend to over-leverage during "Greed" periods (overconfidence bias).

💾 Data Engineering (SQL)

To prepare the data, I used SQL to clean and align the datasets. Key operations included:
Date Normalization: Converting Unix timestamps from Hyperliquid data into standard UTC dates to match the Sentiment index.
Aggregation: Calculating total Closed PnL and average Leverage per account per day.
Filtering: Removing "noise" from the data, such as accounts with zero volume or extreme outliers that could skew the behavioral analysis.

🚀 Getting Started

Prerequisites
Python 3.10+
Pandas, Matplotlib, Seaborn
Jupyter Notebook



























