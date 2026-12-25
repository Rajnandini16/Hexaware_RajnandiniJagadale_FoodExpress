db.shipments.aggregate([
{
$lookup:{
from:"delivery_events",
localField:"shipment_id",
foreignField:"shipment_id",
as:"delivery_events"
}
}
]);
{
  _id: ObjectId('6b27be6f0a18150b71e2ccc9'),
  shipment_id: 101,
  customer_id: 1,
  carrier_id: 1,
  origin_hub_id: 1,
  destination_hub_id: 2,
  employee_id: 2,
  ship_date: ISODate('2026-11-01T00:00:00.000Z'),
  expected_delivery: ISODate('2026-11-04T00:00:00.000Z'),
  actual_delivery: ISODate('2026-11-08T00:00:00.000Z'),
  shipping_cost: 1200,
  status: 'Delivered',
  delivery_events: [
    {
      _id: ObjectId('6b27be770a18150b71e2ccd5'),
      event_id: 1,
      shipment_id: 101,
      event_date: ISODate('2026-11-01T00:00:00.000Z'),
      event_type: 'Picked Up',
      event_location: 'Pune',
      remarks: 'Shipment collected'
    },
    {
      _id: ObjectId('6b27be770a18150b71e2ccd6'),
      event_id: 2,
      shipment_id: 101,
      event_date: ISODate('2026-11-04T00:00:00.000Z'),
      event_type: 'In Transit',
      event_location: 'Mumbai',
      remarks: 'Shipment reached Mumbai'
    },
    {
      _id: ObjectId('6b27be770a18150b71e2ccd7'),
      event_id: 3,
      shipment_id: 101,
      event_date: ISODate('2026-11-08T00:00:00.000Z'),
      event_type: 'Delivered',
      event_location: 'Mumbai',
      remarks: 'Delivered late'
    }
  ]
}
{
  _id: ObjectId('6b27be6f0a18150b71e2ccca'),
  shipment_id: 102,
  customer_id: 1,
  carrier_id: 2,
  origin_hub_id: 1,
  destination_hub_id: 3,
  employee_id: 3,
  ship_date: ISODate('2026-11-03T00:00:00.000Z'),
  expected_delivery: ISODate('2026-11-06T00:00:00.000Z'),
  actual_delivery: ISODate('2026-11-07T00:00:00.000Z'),
  shipping_cost: 900,
  status: 'Delivered',
  delivery_events: [
    {
      _id: ObjectId('6b27be770a18150b71e2ccd8'),
      event_id: 4,
      shipment_id: 102,
      event_date: ISODate('2026-11-03T00:00:00.000Z'),
      event_type: 'Picked Up',
      event_location: 'Pune',
      remarks: 'Shipment collected'
    },
    {
      _id: ObjectId('6b27be770a18150b71e2ccd9'),
      event_id: 5,
      shipment_id: 102,
      event_date: ISODate('2026-11-07T00:00:00.000Z'),
      event_type: 'Delivered',
      event_location: 'Kolhapur',
      remarks: 'Delivered late'
    }
  ]
}
{
  _id: ObjectId('6b27be6f0a18150b71e2cccb'),
  shipment_id: 103,
  customer_id: 1,
  carrier_id: 3,
  origin_hub_id: 2,
  destination_hub_id: 4,
  employee_id: 4,
  ship_date: ISODate('2026-11-05T00:00:00.000Z'),
  expected_delivery: ISODate('2026-11-08T00:00:00.000Z'),
  actual_delivery: ISODate('2026-11-12T00:00:00.000Z'),
  shipping_cost: 1500,
  status: 'Delivered',
  delivery_events: [
    {
      _id: ObjectId('6b27be770a18150b71e2ccda'),
      event_id: 6,
      shipment_id: 103,
      event_date: ISODate('2026-11-05T00:00:00.000Z'),
      event_type: 'Picked Up',
      event_location: 'Mumbai',
      remarks: 'Shipment collected'
    },
    {
      _id: ObjectId('6b27be770a18150b71e2ccdb'),
      event_id: 7,
      shipment_id: 103,
      event_date: ISODate('2026-11-12T00:00:00.000Z'),
      event_type: 'Delivered',
      event_location: 'Nashik',
      remarks: 'Delivered late'
    }
  ]
}
{
  _id: ObjectId('6b27be6f0a18150b71e2cccc'),
  shipment_id: 104,
  customer_id: 2,
  carrier_id: 1,
  origin_hub_id: 2,
  destination_hub_id: 1,
  employee_id: 2,
  ship_date: ISODate('2026-11-07T00:00:00.000Z'),
  expected_delivery: ISODate('2026-11-10T00:00:00.000Z'),
  actual_delivery: ISODate('2026-11-10T00:00:00.000Z'),
  shipping_cost: 800,
  status: 'Delivered',
  delivery_events: [
    {
      _id: ObjectId('6b27be770a18150b71e2ccdc'),
      event_id: 8,
      shipment_id: 104,
      event_date: ISODate('2026-11-07T00:00:00.000Z'),
      event_type: 'Picked Up',
      event_location: 'Mumbai',
      remarks: 'Shipment collected'
    },
    {
      _id: ObjectId('6b27be770a18150b71e2ccdd'),
      event_id: 9,
      shipment_id: 104,
      event_date: ISODate('2026-11-10T00:00:00.000Z'),
      event_type: 'Delivered',
      event_location: 'Pune',
      remarks: 'Delivered on time'
    }
  ]
}
{
  _id: ObjectId('6b27be6f0a18150b71e2cccd'),
  shipment_id: 105,
  customer_id: 2,
  carrier_id: 2,
  origin_hub_id: 3,
  destination_hub_id: 2,
  employee_id: 3,
  ship_date: ISODate('2026-11-09T00:00:00.000Z'),
  expected_delivery: ISODate('2026-11-12T00:00:00.000Z'),
  actual_delivery: ISODate('2026-11-16T00:00:00.000Z'),
  shipping_cost: 1100,
  status: 'Delivered',
  delivery_events: [
    {
      _id: ObjectId('6b27be770a18150b71e2ccde'),
      event_id: 10,
      shipment_id: 105,
      event_date: ISODate('2026-11-09T00:00:00.000Z'),
      event_type: 'Picked Up',
      event_location: 'Kolhapur',
      remarks: 'Shipment collected'
    },
    {
      _id: ObjectId('6b27be770a18150b71e2ccdf'),
      event_id: 11,
      shipment_id: 105,
      event_date: ISODate('2026-11-16T00:00:00.000Z'),
      event_type: 'Delivered',
      event_location: 'Mumbai',
      remarks: 'Delivered late'
    }
  ]
}
{
  _id: ObjectId('6b27be6f0a18150b71e2ccce'),
  shipment_id: 106,
  customer_id: 3,
  carrier_id: 3,
  origin_hub_id: 1,
  destination_hub_id: 3,
  employee_id: 4,
  ship_date: ISODate('2026-11-11T00:00:00.000Z'),
  expected_delivery: ISODate('2026-11-14T00:00:00.000Z'),
  actual_delivery: ISODate('2026-11-14T00:00:00.000Z'),
  shipping_cost: 700,
  status: 'Delivered',
  delivery_events: [
    {
      _id: ObjectId('6b27be770a18150b71e2cce0'),
      event_id: 12,
      shipment_id: 106,
      event_date: ISODate('2026-11-11T00:00:00.000Z'),
      event_type: 'Picked Up',
      event_location: 'Pune',
      remarks: 'Shipment collected'
    },
    {
      _id: ObjectId('6b27be770a18150b71e2cce1'),
      event_id: 13,
      shipment_id: 106,
      event_date: ISODate('2026-11-14T00:00:00.000Z'),
      event_type: 'Delivered',
      event_location: 'Kolhapur',
      remarks: 'Delivered on time'
    }
  ]
}
{
  _id: ObjectId('6b27be6f0a18150b71e2cccf'),
  shipment_id: 107,
  customer_id: 3,
  carrier_id: 4,
  origin_hub_id: 2,
  destination_hub_id: 5,
  employee_id: 5,
  ship_date: ISODate('2026-11-13T00:00:00.000Z'),
  expected_delivery: ISODate('2026-11-16T00:00:00.000Z'),
  actual_delivery: null,
  shipping_cost: 1800,
  status: 'In Transit',
  delivery_events: [
    {
      _id: ObjectId('6b27be770a18150b71e2cce2'),
      event_id: 14,
      shipment_id: 107,
      event_date: ISODate('2026-11-13T00:00:00.000Z'),
      event_type: 'Picked Up',
      event_location: 'Mumbai',
      remarks: 'Shipment collected'
    },
    {
      _id: ObjectId('6b27be770a18150b71e2cce3'),
      event_id: 15,
      shipment_id: 107,
      event_date: ISODate('2026-11-16T00:00:00.000Z'),
      event_type: 'In Transit',
      event_location: 'Nagpur',
      remarks: 'Shipment in transit'
    }
  ]
}
{
  _id: ObjectId('6b27be6f0a18150b71e2ccd0'),
  shipment_id: 108,
  customer_id: 4,
  carrier_id: 1,
  origin_hub_id: 3,
  destination_hub_id: 1,
  employee_id: 6,
  ship_date: ISODate('2026-11-15T00:00:00.000Z'),
  expected_delivery: ISODate('2026-11-18T00:00:00.000Z'),
  actual_delivery: ISODate('2026-11-22T00:00:00.000Z'),
  shipping_cost: 950,
  status: 'Delivered',
  delivery_events: [
    {
      _id: ObjectId('6b27be770a18150b71e2cce4'),
      event_id: 16,
      shipment_id: 108,
      event_date: ISODate('2026-11-15T00:00:00.000Z'),
      event_type: 'Picked Up',
      event_location: 'Kolhapur',
      remarks: 'Shipment collected'
    },
    {
      _id: ObjectId('6b27be770a18150b71e2cce5'),
      event_id: 17,
      shipment_id: 108,
      event_date: ISODate('2026-11-22T00:00:00.000Z'),
      event_type: 'Delivered',
      event_location: 'Pune',
      remarks: 'Delivered late'
    }
  ]
}
{
  _id: ObjectId('6b27be6f0a18150b71e2ccd1'),
  shipment_id: 109,
  customer_id: 4,
  carrier_id: 2,
  origin_hub_id: 1,
  destination_hub_id: 2,
  employee_id: 2,
  ship_date: ISODate('2026-11-17T00:00:00.000Z'),
  expected_delivery: ISODate('2026-11-20T00:00:00.000Z'),
  actual_delivery: ISODate('2026-11-20T00:00:00.000Z'),
  shipping_cost: 650,
  status: 'Delivered',
  delivery_events: [
    {
      _id: ObjectId('6b27be770a18150b71e2cce6'),
      event_id: 18,
      shipment_id: 109,
      event_date: ISODate('2026-11-17T00:00:00.000Z'),
      event_type: 'Picked Up',
      event_location: 'Pune',
      remarks: 'Shipment collected'
    },
    {
      _id: ObjectId('6b27be770a18150b71e2cce7'),
      event_id: 19,
      shipment_id: 109,
      event_date: ISODate('2026-11-20T00:00:00.000Z'),
      event_type: 'Delivered',
      event_location: 'Mumbai',
      remarks: 'Delivered on time'
    }
  ]
}
{
  _id: ObjectId('6b27be6f0a18150b71e2ccd2'),
  shipment_id: 110,
  customer_id: 5,
  carrier_id: 3,
  origin_hub_id: 2,
  destination_hub_id: 3,
  employee_id: 3,
  ship_date: ISODate('2026-11-19T00:00:00.000Z'),
  expected_delivery: ISODate('2026-11-22T00:00:00.000Z'),
  actual_delivery: null,
  shipping_cost: 1300,
  status: 'In Transit',
  delivery_events: [
    {
      _id: ObjectId('6b27be770a18150b71e2cce8'),
      event_id: 20,
      shipment_id: 110,
      event_date: ISODate('2026-11-19T00:00:00.000Z'),
      event_type: 'Picked Up',
      event_location: 'Mumbai',
      remarks: 'Shipment collected'
    },
    {
      _id: ObjectId('6b27be770a18150b71e2cce9'),
      event_id: 21,
      shipment_id: 110,
      event_date: ISODate('2026-11-22T00:00:00.000Z'),
      event_type: 'In Transit',
      event_location: 'Kolhapur',
      remarks: 'Shipment in transit'
    }
  ]
}
{
  _id: ObjectId('6b27be6f0a18150b71e2ccd3'),
  shipment_id: 111,
  customer_id: 5,
  carrier_id: 1,
  origin_hub_id: 3,
  destination_hub_id: 2,
  employee_id: 4,
  ship_date: ISODate('2026-11-21T00:00:00.000Z'),
  expected_delivery: ISODate('2026-11-24T00:00:00.000Z'),
  actual_delivery: ISODate('2026-11-28T00:00:00.000Z'),
  shipping_cost: 1000,
  status: 'Delivered',
  delivery_events: [
    {
      _id: ObjectId('6b27be770a18150b71e2ccea'),
      event_id: 22,
      shipment_id: 111,
      event_date: ISODate('2026-11-21T00:00:00.000Z'),
      event_type: 'Picked Up',
      event_location: 'Kolhapur',
      remarks: 'Shipment collected'
    },
    {
      _id: ObjectId('6b27be770a18150b71e2cceb'),
      event_id: 23,
      shipment_id: 111,
      event_date: ISODate('2026-11-28T00:00:00.000Z'),
      event_type: 'Delivered',
      event_location: 'Mumbai',
      remarks: 'Delivered late'
    }
  ]
}
{
  _id: ObjectId('6b27be6f0a18150b71e2ccd4'),
  shipment_id: 112,
  customer_id: 2,
  carrier_id: 4,
  origin_hub_id: 1,
  destination_hub_id: 1,
  employee_id: 5,
  ship_date: ISODate('2026-11-23T00:00:00.000Z'),
  expected_delivery: ISODate('2026-11-26T00:00:00.000Z'),
  actual_delivery: ISODate('2026-11-26T00:00:00.000Z'),
  shipping_cost: 500,
  status: 'Delivered',
  delivery_events: [
    {
      _id: ObjectId('6b27be770a18150b71e2ccec'),
      event_id: 24,
      shipment_id: 112,
      event_date: ISODate('2026-11-23T00:00:00.000Z'),
      event_type: 'Picked Up',
      event_location: 'Pune',
      remarks: 'Shipment collected'
    },
    {
      _id: ObjectId('6b27be770a18150b71e2cced'),
      event_id: 25,
      shipment_id: 112,
      event_date: ISODate('2026-11-26T00:00:00.000Z'),
      event_type: 'Delivered',
      event_location: 'Pune',
      remarks: 'Delivered on time'
    }
  ]
}
db.customers.aggregate([
{
$lookup:{
from:"shipments",
localField:"customer_id",
foreignField:"customer_id",
as:"shipments"
}
}
]);
{
  _id: ObjectId('6b27be640a18150b71e2ccbe'),
  customer_id: 1,
  customer_name: 'Aarav Sharma',
  city: 'Pune',
  shipments: [
    {
      _id: ObjectId('6b27be6f0a18150b71e2ccc9'),
      shipment_id: 101,
      customer_id: 1,
      carrier_id: 1,
      origin_hub_id: 1,
      destination_hub_id: 2,
      employee_id: 2,
      ship_date: ISODate('2026-11-01T00:00:00.000Z'),
      expected_delivery: ISODate('2026-11-04T00:00:00.000Z'),
      actual_delivery: ISODate('2026-11-08T00:00:00.000Z'),
      shipping_cost: 1200,
      status: 'Delivered'
    },
    {
      _id: ObjectId('6b27be6f0a18150b71e2ccca'),
      shipment_id: 102,
      customer_id: 1,
      carrier_id: 2,
      origin_hub_id: 1,
      destination_hub_id: 3,
      employee_id: 3,
      ship_date: ISODate('2026-11-03T00:00:00.000Z'),
      expected_delivery: ISODate('2026-11-06T00:00:00.000Z'),
      actual_delivery: ISODate('2026-11-07T00:00:00.000Z'),
      shipping_cost: 900,
      status: 'Delivered'
    },
    {
      _id: ObjectId('6b27be6f0a18150b71e2cccb'),
      shipment_id: 103,
      customer_id: 1,
      carrier_id: 3,
      origin_hub_id: 2,
      destination_hub_id: 4,
      employee_id: 4,
      ship_date: ISODate('2026-11-05T00:00:00.000Z'),
      expected_delivery: ISODate('2026-11-08T00:00:00.000Z'),
      actual_delivery: ISODate('2026-11-12T00:00:00.000Z'),
      shipping_cost: 1500,
      status: 'Delivered'
    }
  ]
}
{
  _id: ObjectId('6b27be640a18150b71e2ccbf'),
  customer_id: 2,
  customer_name: 'Priya Patil',
  city: 'Mumbai',
  shipments: [
    {
      _id: ObjectId('6b27be6f0a18150b71e2cccc'),
      shipment_id: 104,
      customer_id: 2,
      carrier_id: 1,
      origin_hub_id: 2,
      destination_hub_id: 1,
      employee_id: 2,
      ship_date: ISODate('2026-11-07T00:00:00.000Z'),
      expected_delivery: ISODate('2026-11-10T00:00:00.000Z'),
      actual_delivery: ISODate('2026-11-10T00:00:00.000Z'),
      shipping_cost: 800,
      status: 'Delivered'
    },
    {
      _id: ObjectId('6b27be6f0a18150b71e2cccd'),
      shipment_id: 105,
      customer_id: 2,
      carrier_id: 2,
      origin_hub_id: 3,
      destination_hub_id: 2,
      employee_id: 3,
      ship_date: ISODate('2026-11-09T00:00:00.000Z'),
      expected_delivery: ISODate('2026-11-12T00:00:00.000Z'),
      actual_delivery: ISODate('2026-11-16T00:00:00.000Z'),
      shipping_cost: 1100,
      status: 'Delivered'
    },
    {
      _id: ObjectId('6b27be6f0a18150b71e2ccd4'),
      shipment_id: 112,
      customer_id: 2,
      carrier_id: 4,
      origin_hub_id: 1,
      destination_hub_id: 1,
      employee_id: 5,
      ship_date: ISODate('2026-11-23T00:00:00.000Z'),
      expected_delivery: ISODate('2026-11-26T00:00:00.000Z'),
      actual_delivery: ISODate('2026-11-26T00:00:00.000Z'),
      shipping_cost: 500,
      status: 'Delivered'
    }
  ]
}
{
  _id: ObjectId('6b27be640a18150b71e2ccc0'),
  customer_id: 3,
  customer_name: 'Rohan Desai',
  city: 'Kolhapur',
  shipments: [
    {
      _id: ObjectId('6b27be6f0a18150b71e2ccce'),
      shipment_id: 106,
      customer_id: 3,
      carrier_id: 3,
      origin_hub_id: 1,
      destination_hub_id: 3,
      employee_id: 4,
      ship_date: ISODate('2026-11-11T00:00:00.000Z'),
      expected_delivery: ISODate('2026-11-14T00:00:00.000Z'),
      actual_delivery: ISODate('2026-11-14T00:00:00.000Z'),
      shipping_cost: 700,
      status: 'Delivered'
    },
    {
      _id: ObjectId('6b27be6f0a18150b71e2cccf'),
      shipment_id: 107,
      customer_id: 3,
      carrier_id: 4,
      origin_hub_id: 2,
      destination_hub_id: 5,
      employee_id: 5,
      ship_date: ISODate('2026-11-13T00:00:00.000Z'),
      expected_delivery: ISODate('2026-11-16T00:00:00.000Z'),
      actual_delivery: null,
      shipping_cost: 1800,
      status: 'In Transit'
    }
  ]
}
{
  _id: ObjectId('6b27be640a18150b71e2ccc1'),
  customer_id: 4,
  customer_name: 'Sneha Joshi',
  city: 'Sangli',
  shipments: [
    {
      _id: ObjectId('6b27be6f0a18150b71e2ccd0'),
      shipment_id: 108,
      customer_id: 4,
      carrier_id: 1,
      origin_hub_id: 3,
      destination_hub_id: 1,
      employee_id: 6,
      ship_date: ISODate('2026-11-15T00:00:00.000Z'),
      expected_delivery: ISODate('2026-11-18T00:00:00.000Z'),
      actual_delivery: ISODate('2026-11-22T00:00:00.000Z'),
      shipping_cost: 950,
      status: 'Delivered'
    },
    {
      _id: ObjectId('6b27be6f0a18150b71e2ccd1'),
      shipment_id: 109,
      customer_id: 4,
      carrier_id: 2,
      origin_hub_id: 1,
      destination_hub_id: 2,
      employee_id: 2,
      ship_date: ISODate('2026-11-17T00:00:00.000Z'),
      expected_delivery: ISODate('2026-11-20T00:00:00.000Z'),
      actual_delivery: ISODate('2026-11-20T00:00:00.000Z'),
      shipping_cost: 650,
      status: 'Delivered'
    }
  ]
}
{
  _id: ObjectId('6b27be640a18150b71e2ccc2'),
  customer_id: 5,
  customer_name: 'Neha Kulkarni',
  city: 'Satara',
  shipments: [
    {
      _id: ObjectId('6b27be6f0a18150b71e2ccd2'),
      shipment_id: 110,
      customer_id: 5,
      carrier_id: 3,
      origin_hub_id: 2,
      destination_hub_id: 3,
      employee_id: 3,
      ship_date: ISODate('2026-11-19T00:00:00.000Z'),
      expected_delivery: ISODate('2026-11-22T00:00:00.000Z'),
      actual_delivery: null,
      shipping_cost: 1300,
      status: 'In Transit'
    },
    {
      _id: ObjectId('6b27be6f0a18150b71e2ccd3'),
      shipment_id: 111,
      customer_id: 5,
      carrier_id: 1,
      origin_hub_id: 3,
      destination_hub_id: 2,
      employee_id: 4,
      ship_date: ISODate('2026-11-21T00:00:00.000Z'),
      expected_delivery: ISODate('2026-11-24T00:00:00.000Z'),
      actual_delivery: ISODate('2026-11-28T00:00:00.000Z'),
      shipping_cost: 1000,
      status: 'Delivered'
    }
  ]
}
db.carriers.aggregate([
{
$lookup:{
from:"shipments",
localField:"carrier_id",
foreignField:"carrier_id",
as:"shipments"
}
},
{
$unwind:"$shipments"
},
{
$match:{
"shipments.actual_delivery":{$ne:null}
}
},
{
$group:{
_id:"$carrier_id",
carrier_name:{$first:"$carrier_name"},
totalShipments:{$sum:1},
averageDelay:{
$avg:{
$divide:[
{
$subtract:[
"$shipments.actual_delivery",
"$shipments.expected_delivery"
]
},
86400000
]
}
}
}
},
{
$project:{
_id:1,
carrier_name:1,
totalShipments:1,
averageDelay:1
}
}
]);
{
  _id: 3,
  carrier_name: 'Delhivery',
  totalShipments: 2,
  averageDelay: 2
}
{
  _id: 1,
  carrier_name: 'BlueDart',
  totalShipments: 4,
  averageDelay: 3
}
{
  _id: 2,
  carrier_name: 'DTDC',
  totalShipments: 3,
  averageDelay: 1.6666666666666667
}
{
  _id: 4,
  carrier_name: 'Ecom Express',
  totalShipments: 1,
  averageDelay: 0
}
LogisticsDB


