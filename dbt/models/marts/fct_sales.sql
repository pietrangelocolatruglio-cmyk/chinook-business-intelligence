-- Unisco le righe fattura con data e cliente per fare la tabella vendite
select
    l.invoice_line_id,
    l.invoice_id,
    i.invoice_date,
    i.customer_id,
    l.track_id,
    l.unit_price,
    l.quantity,
    l.line_amount
from {{ ref('stg_invoice_line') }} l
left join {{ ref('stg_invoice') }} i
    on l.invoice_id = i.invoice_id
