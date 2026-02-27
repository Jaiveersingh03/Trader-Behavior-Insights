select * from sentiment

SELECT column_name 
FROM information_schema.columns
WHERE table_name = 'trade';

-- Aggregate trader performance per day

SELECT "account",date(trade."time") AS trade_date,
SUM("closed_pnl") AS daily_pnl,
AVG(CASE WHEN "closed_pnl" > 0 THEN 1 ELSE 0 END) AS win_rate
FROM trade
GROUP BY "account",date(trade."time");

--Fear VS Greed

SELECT classification,AVG(closed_pnl) AS avg_pnl,
AVG(CASE WHEN closed_pnl > 0 THEN 1 ELSE 0 END) AS avg_win_rate
FROM trade
GROUP BY classification
ORDER BY classification;

--Trade Frequency

SELECT classification,COUNT(*) AS total_trades,
ROUND((COUNT(*)::numeric / COUNT(DISTINCT DATE(time)))::numeric, 2) AS avg_trades_per_day
FROM trade
GROUP BY classification;


SELECT classification,ROUND(AVG("value")::numeric,2) AS avg_leverage,
PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "value") AS median_leverage,
PERCENTILE_CONT(0.9) WITHIN GROUP (ORDER BY "value") AS p90_leverage
FROM trade
WHERE "value" is not null
GROUP BY classification;

SELECT classification,SUM(CASE WHEN side = 'BUY' THEN 1 ELSE 0 END) AS long_trades,
SUM(CASE WHEN side = 'SELL' THEN 1 ELSE 0 END) AS short_trades,
ROUND(SUM(CASE WHEN side = 'BUY' THEN 1 ELSE 0 END)::numeric/ 
Greatest(SUM(CASE WHEN side = 'SELL' THEN 1 ELSE 0 END), 1),2) AS long_short_ratio
FROM trade
GROUP BY classification
limit 5;

WITH lev AS (
    SELECT account, AVG("value") AS avg_leverage
    FROM trade
    GROUP BY account
)
SELECT 
    CASE WHEN avg_leverage >= 50 THEN 'High Leverage'
         ELSE 'Low Leverage' END AS segment,
    COUNT(*) AS num_traders,
    ROUND(AVG(avg_leverage)::numeric,2) AS segment_avg_leverage
FROM lev
GROUP BY segment;

WITH freq AS (
    SELECT account, COUNT(*) AS total_trades
    FROM trade
    GROUP BY account
)
SELECT 
    CASE WHEN total_trades > 600 THEN 'Frequent Trader'
         ELSE 'Infrequent Trader' END AS segment,
    COUNT(*) AS num_traders,
    ROUND(AVG(total_trades)::numeric,2) AS avg_trades
FROM freq
GROUP BY segment;


WITH pnl AS (
    SELECT 
        account,
        AVG(closed_pnl) AS avg_pnl,
        SUM(CASE WHEN closed_pnl > 0 THEN 1 ELSE 0 END)::FLOAT / COUNT(*) AS win_rate
    FROM trade
    GROUP BY account
)
SELECT 
    CASE WHEN win_rate >= 0.50 AND avg_pnl > 0 
         THEN 'Consistent Winner'
         ELSE 'Inconsistent Trader' END AS segment,
    COUNT(*) AS num_accounts,
    ROUND(AVG(win_rate)::numeric,2) AS avg_win_rate
FROM pnl
GROUP BY segment;



















