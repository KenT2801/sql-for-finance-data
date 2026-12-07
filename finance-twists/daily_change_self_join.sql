-- Self-join: daily price change per ticker.
select today.ticker, today.trade_date, today.close - yesterday.close as daily_change
from prices today join prices yesterday
on DATEDIFF(today.trade_date,yesterday.trade_date)=1 on today.ticker = yesterday.ticker