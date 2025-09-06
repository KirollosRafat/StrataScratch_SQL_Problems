SELECT COUNT(shipment_id),SUBSTRING(shipment_date,1,7) AS date_ym
FROM amazon_shipment
GROUP BY date_ym;