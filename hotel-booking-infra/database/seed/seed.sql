INSERT INTO hotel_bookings (

org_id,

hotel_id,

city,

checkin_date,

checkout_date,

amount,

status,

created_at

)

SELECT

uuid_generate_v4(),

'Hotel-'||g,

ARRAY['delhi','mumbai','bangalore','chennai'][floor(random()*4+1)],

CURRENT_DATE,

CURRENT_DATE+2,

(random()*10000)::numeric(12,2),

ARRAY['CONFIRMED','PENDING','CANCELLED'][floor(random()*3+1)],

NOW()-(random()*30||' days')::interval

FROM generate_series(1,100) g;


INSERT INTO booking_events(

booking_id,

event_type,

payload,

created_at

)

SELECT

id,

'BOOKING_CREATED',

'{"status":"created"}',

NOW()

FROM hotel_bookings

LIMIT 50;