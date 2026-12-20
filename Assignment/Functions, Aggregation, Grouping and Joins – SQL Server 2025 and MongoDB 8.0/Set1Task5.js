db.customers.insertMany([
{customer_id:1,customer_name:"Aarav Sharma",city:"Pune"},
{customer_id:2,customer_name:"Priya Patil",city:"Mumbai"},
{customer_id:3,customer_name:"Rohan Desai",city:"Kolhapur"},
{customer_id:4,customer_name:"Sneha Joshi",city:"Sangli"},
{customer_id:5,customer_name:"Neha Kulkarni",city:"Satara"}
]);
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('6b27b0c30a18150b71e2cc87'),
    '1': ObjectId('6b27b0c30a18150b71e2cc88'),
    '2': ObjectId('6b27b0c30a18150b71e2cc89'),
    '3': ObjectId('6b27b0c30a18150b71e2cc8a'),
    '4': ObjectId('6b27b0c30a18150b71e2cc8b')
  }
}
db.products.insertMany([
{product_id:1,product_name:"Laptop",category:"Electronics",price:50000},
{product_id:2,product_name:"Phone",category:"Electronics",price:20000},
{product_id:3,product_name:"Mouse",category:"Accessories",price:500},
{product_id:4,product_name:"Chair",category:"Furniture",price:3000},
{product_id:5,product_name:"Desk",category:"Furniture",price:7000}
]);
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('6b27b0ca0a18150b71e2cc8c'),
    '1': ObjectId('6b27b0ca0a18150b71e2cc8d'),
    '2': ObjectId('6b27b0ca0a18150b71e2cc8e'),
    '3': ObjectId('6b27b0ca0a18150b71e2cc8f'),
    '4': ObjectId('6b27b0ca0a18150b71e2cc90')
  }
}
db.orders.insertMany([
{order_id:101,customer_id:1,order_date:new Date("2025-01-05")},
{order_id:102,customer_id:1,order_date:new Date("2025-01-15")},
{order_id:103,customer_id:1,order_date:new Date("2025-02-10")},
{order_id:104,customer_id:1,order_date:new Date("2025-02-10")},
{order_id:105,customer_id:2,order_date:new Date("2025-02-20")},
{order_id:106,customer_id:2,order_date:new Date("2025-03-05")},
{order_id:107,customer_id:3,order_date:new Date("2025-03-05")},
{order_id:108,customer_id:4,order_date:new Date("2025-03-15")}
]);
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('6b27b0d20a18150b71e2cc91'),
    '1': ObjectId('6b27b0d20a18150b71e2cc92'),
    '2': ObjectId('6b27b0d20a18150b71e2cc93'),
    '3': ObjectId('6b27b0d20a18150b71e2cc94'),
    '4': ObjectId('6b27b0d20a18150b71e2cc95'),
    '5': ObjectId('6b27b0d20a18150b71e2cc96'),
    '6': ObjectId('6b27b0d20a18150b71e2cc97'),
    '7': ObjectId('6b27b0d20a18150b71e2cc98')
  }
}
db.order_items.insertMany([
{item_id:1,order_id:101,product_id:1,quantity:1,unit_price:50000},
{item_id:2,order_id:101,product_id:3,quantity:2,unit_price:500},
{item_id:3,order_id:102,product_id:2,quantity:1,unit_price:20000},
{item_id:4,order_id:103,product_id:1,quantity:1,unit_price:50000},
{item_id:5,order_id:104,product_id:4,quantity:2,unit_price:3000},
{item_id:6,order_id:105,product_id:2,quantity:1,unit_price:20000},
{item_id:7,order_id:105,product_id:3,quantity:1,unit_price:500},
{item_id:8,order_id:106,product_id:4,quantity:1,unit_price:3000},
{item_id:9,order_id:106,product_id:5,quantity:1,unit_price:7000},
{item_id:10,order_id:107,product_id:1,quantity:1,unit_price:50000},
{item_id:11,order_id:108,product_id:5,quantity:1,unit_price:7000},
{item_id:12,order_id:108,product_id:3,quantity:1,unit_price:500}
]);
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('6b27b0da0a18150b71e2cc99'),
    '1': ObjectId('6b27b0da0a18150b71e2cc9a'),
    '2': ObjectId('6b27b0da0a18150b71e2cc9b'),
    '3': ObjectId('6b27b0da0a18150b71e2cc9c'),
    '4': ObjectId('6b27b0da0a18150b71e2cc9d'),
    '5': ObjectId('6b27b0da0a18150b71e2cc9e'),
    '6': ObjectId('6b27b0da0a18150b71e2cc9f'),
    '7': ObjectId('6b27b0da0a18150b71e2cca0'),
    '8': ObjectId('6b27b0da0a18150b71e2cca1'),
    '9': ObjectId('6b27b0da0a18150b71e2cca2'),
    '10': ObjectId('6b27b0da0a18150b71e2cca3'),
    '11': ObjectId('6b27b0da0a18150b71e2cca4')
  }
}
db.orders.aggregate([
{$match:{order_date:{$gte:new Date("2025-01-01"),$lt:new Date("2026-01-01")}}},
{$lookup:{from:"order_items",localField:"order_id",foreignField:"order_id",as:"items"}},
{$unwind:"$items"},
{$group:{_id:{$dateToString:{format:"%Y-%m",date:"$order_date"}},TotalSales:{$sum:{$multiply:["$items.quantity","$items.unit_price"]}}}},
{$sort:{_id:1}}
]);
{
  _id: '2025-01',
  TotalSales: 71000
}
{
  _id: '2025-02',
  TotalSales: 76500
}
{
  _id: '2025-03',
  TotalSales: 67500
}
db.order_items.aggregate([
{$match:{quantity:{$gt:0}}},
{$group:{_id:"$product_id",TotalRevenue:{$sum:{$multiply:["$quantity","$unit_price"]}}}},
{$sort:{TotalRevenue:-1}},
{$limit:5},
{$lookup:{from:"products",localField:"_id",foreignField:"product_id",as:"product"}},
{$unwind:"$product"},
{$project:{_id:0,ProductID:"$_id",ProductName:"$product.product_name",TotalRevenue:1}}
]);
{
  TotalRevenue: 150000,
  ProductID: 1,
  ProductName: 'Laptop'
}
{
  TotalRevenue: 40000,
  ProductID: 2,
  ProductName: 'Phone'
}
{
  TotalRevenue: 14000,
  ProductID: 5,
  ProductName: 'Desk'
}
{
  TotalRevenue: 9000,
  ProductID: 4,
  ProductName: 'Chair'
}
{
  TotalRevenue: 2000,
  ProductID: 3,
  ProductName: 'Mouse'
}
db.orders.aggregate([
{$lookup:{from:"order_items",localField:"order_id",foreignField:"order_id",as:"items"}},
{$unwind:"$items"},
{$group:{_id:{order_id:"$order_id",customer_id:"$customer_id"},BasketValue:{$sum:{$multiply:["$items.quantity","$items.unit_price"]}}}},
{$lookup:{from:"customers",localField:"_id.customer_id",foreignField:"customer_id",as:"customer"}},
{$unwind:"$customer"},
{$group:{_id:"$customer.city",AverageBasketValue:{$avg:"$BasketValue"}}},
{$project:{_id:0,City:"$_id",AverageBasketValue:{$round:["$AverageBasketValue",2]}}},
{$sort:{City:1}}
]);
{
  City: 'Kolhapur',
  AverageBasketValue: 50000
}
{
  City: 'Mumbai',
  AverageBasketValue: 15250
}
{
  City: 'Pune',
  AverageBasketValue: 31750
}
{
  City: 'Sangli',
  AverageBasketValue: 7500
}
RetailSalesDB


