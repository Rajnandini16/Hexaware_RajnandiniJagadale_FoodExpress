db.products.insertOne({product_id:101,product_name:"Laptop",category_id:1,stock_quantity:20,price:55000});
{
  acknowledged: true,
  insertedId: ObjectId('6b27dce25b97a83b77ea3810')
}
db.products.updateOne({product_id:101,stock_quantity:{$gte:2}},{$inc:{stock_quantity:-2}});
{
  acknowledged: true,
  insertedId: null,
  matchedCount: 1,
  modifiedCount: 1,
  upsertedCount: 0
}
db.products.findOne({product_id:101});
{
  _id: ObjectId('6b27dce25b97a83b77ea3810'),
  product_id: 101,
  product_name: 'Laptop',
  category_id: 1,
  stock_quantity: 18,
  price: 55000
}
db.products.updateOne({product_id:101},{$inc:{stock_quantity:2}});
{
  acknowledged: true,
  insertedId: null,
  matchedCount: 1,
  modifiedCount: 1,
  upsertedCount: 0
}
db.products.findOne({product_id:101});
{
  _id: ObjectId('6b27dce25b97a83b77ea3810'),
  product_id: 101,
  product_name: 'Laptop',
  category_id: 1,
  stock_quantity: 20,
  price: 55000
}
RetailInventoryDB


