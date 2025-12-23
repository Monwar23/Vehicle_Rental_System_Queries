-- query 1
select
  b.booking_id,
  u.name as customer_name,
  v.name as vehicle_name,
  b.start_date,
  b.end_date,
  b.status
from
  bookings as b
  join users as u on b.user_id = u.user_id
  join vehicles as v on b.vehicle_id = v.vehicle_id

  -- query 2
select
  *
from
  vehicles as v
where
  not exists (
    select
      *
    from
      bookings as b
    where
      b.vehicle_id = v.vehicle_id
  );

-- query 3
select * from vehicles where status = 'available' and type = 'car'

-- query 4
select 
    v.name as vehicle_name,
    count(b.booking_id) as total_bookings
from vehicles as v
left join bookings as b on v.vehicle_id = b.vehicle_id
group by v.vehicle_id, v.name
having count(b.booking_id) > 2;