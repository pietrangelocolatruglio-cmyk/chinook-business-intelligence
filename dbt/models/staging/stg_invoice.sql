-- Esempio: pulisco qualche nome e preparo i campi principali delle fatture
select
    InvoiceId as invoice_id,
    CustomerId as customer_id,
    date(InvoiceDate) as invoice_date,
    BillingCountry as billing_country,
    Total as invoice_total
from {{ source('chinook', 'Invoice') }}
