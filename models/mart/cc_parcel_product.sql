select
 p.parcel_id
 , pp.model_name
 , p.parcel_tracking
 , p.transporter
 , p.priority
 , p.date_purchase
 , p.date_shipping
 , p.date_delivery
 , p.date_cancelled
 , p.month_purchase
 , p.status
 , p.expedition_time
 , p.transport_time
 , p.delivery_time
 , p.delay
 , pp.quantity as qty
FROM {{ ref("cc_parcel")}} as p
JOIN {{ ref("stg_circle__parcel_product") }} as pp
 using(parcel_id)