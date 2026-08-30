SELECT c.client_id,p.invoice_id,p.date,p.amount,p.payment_method,pm.name
FROM sql_invoicing.payments AS p
JOIN sql_invoicing.payment_methods AS pm
ON p.payment_method=pm.payment_method_id
JOIN sql_invoicing.clients AS c
ON P.client_id=c.client_id;