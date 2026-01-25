--Task 1
select
a.stock_code as "Stock Code",
a.qty as "Quantity",
a.price as "Price",
br.broker_name as "Broker Name",
tg.transaction_date as transaction_date
from platform_a_transactions as a
join transaction_gateway as tg on a.txn_id=tg.external_txn_id
join brokers as br on tg.broker_id=br.broker_id;

--Task 2
select
br.broker_name as "Broker Name",
count(tg.broker_id) as "Number of Transactions"
from brokers as br
join transaction_gateway as tg on br.broker_id=tg.broker_id
group by br.broker_name
order by br.broker_name asc;

--Task 3
with transactions as (
    select 'Platform A' as platform_name, price as total_trade 
    from platform_a_transactions
    union all
    select 'Platform B', amount 
    from platform_b_transactions
	union all
    select 'Platform C', trade_value 
    from platform_c_transactions
)
select 
    platform_name, 
    sum(total_trade) as total_trade_value
from transactions
group by platform_name
order by platform_name asc;

--Task 5
with transactions_1 as (
	select 'Platform A' as platform_name, txn_id as transaction_id, 
	stock_code as stock_code, qty as volume, price as trade_value
	from platform_a_transactions
	union all
	select 'Platform B', transaction_ref, symbol, volume, amount
	from platform_b_transactions
	union all
	select  'Platform C', id, ticker, shares, trade_value
	from platform_c_transactions
)
select
tr1.transaction_id,
tr1.platform_name,
tr1.stock_code,
tr1.volume,
tr1.trade_value,
br.broker_name,
tg.transaction_date
from transactions_1 as tr1
join transaction_gateway as tg on tr1.transaction_id=tg.external_txn_id
join brokers as br on tg.broker_id=br.broker_id;