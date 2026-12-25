db.product_returns.aggregate([
{$lookup:{from:"customers",localField:"customer_id",foreignField:"customer_id",as:"customer"}},
{$lookup:{from:"return_feedback",localField:"return_id",foreignField:"return_id",as:"feedback"}},
{$unwind:"$customer"},
{$project:{_id:0,return_id:1,return_date:1,return_quantity:1,return_reason:1,customer_name:"$customer.customer_name",feedback:1}}
]);
{
  return_id: 201,
  return_date: ISODate('2026-04-01T00:00:00.000Z'),
  return_quantity: 2,
  return_reason: 'Damaged product',
  feedback: [
    {
      _id: ObjectId('6b27c4bf0a18150b71e2cd68'),
      feedback_id: 401,
      return_id: 201,
      customer_id: 1,
      rating: 2,
      feedback_text: 'Product arrived damaged',
      feedback_date: ISODate('2026-04-04T00:00:00.000Z')
    }
  ],
  customer_name: 'Aarav Sharma'
}
{
  return_id: 202,
  return_date: ISODate('2026-04-05T00:00:00.000Z'),
  return_quantity: 2,
  return_reason: 'Wrong product',
  feedback: [
    {
      _id: ObjectId('6b27c4bf0a18150b71e2cd69'),
      feedback_id: 402,
      return_id: 202,
      customer_id: 2,
      rating: 3,
      feedback_text: 'Received a different model',
      feedback_date: ISODate('2026-04-08T00:00:00.000Z')
    }
  ],
  customer_name: 'Priya Patil'
}
{
  return_id: 203,
  return_date: ISODate('2026-04-10T00:00:00.000Z'),
  return_quantity: 1,
  return_reason: 'Quality issue',
  feedback: [
    {
      _id: ObjectId('6b27c4bf0a18150b71e2cd6a'),
      feedback_id: 403,
      return_id: 203,
      customer_id: 3,
      rating: 2,
      feedback_text: 'Product quality was poor',
      feedback_date: ISODate('2026-04-13T00:00:00.000Z')
    }
  ],
  customer_name: 'Rohan Desai'
}
{
  return_id: 204,
  return_date: ISODate('2026-04-15T00:00:00.000Z'),
  return_quantity: 1,
  return_reason: 'Damaged product',
  feedback: [
    {
      _id: ObjectId('6b27c4bf0a18150b71e2cd6b'),
      feedback_id: 404,
      return_id: 204,
      customer_id: 4,
      rating: 1,
      feedback_text: 'Very poor product condition',
      feedback_date: ISODate('2026-04-18T00:00:00.000Z')
    }
  ],
  customer_name: 'Sneha Joshi'
}
{
  return_id: 205,
  return_date: ISODate('2026-04-20T00:00:00.000Z'),
  return_quantity: 2,
  return_reason: 'Changed mind',
  feedback: [
    {
      _id: ObjectId('6b27c4bf0a18150b71e2cd6c'),
      feedback_id: 405,
      return_id: 205,
      customer_id: 5,
      rating: 4,
      feedback_text: 'Return process was simple',
      feedback_date: ISODate('2026-04-23T00:00:00.000Z')
    }
  ],
  customer_name: 'Neha Kulkarni'
}
{
  return_id: 206,
  return_date: ISODate('2026-04-25T00:00:00.000Z'),
  return_quantity: 3,
  return_reason: 'Not working',
  feedback: [
    {
      _id: ObjectId('6b27c4bf0a18150b71e2cd6d'),
      feedback_id: 406,
      return_id: 206,
      customer_id: 6,
      rating: 2,
      feedback_text: 'Product stopped working',
      feedback_date: ISODate('2026-04-28T00:00:00.000Z')
    }
  ],
  customer_name: 'Karan Shah'
}
{
  return_id: 207,
  return_date: ISODate('2026-05-01T00:00:00.000Z'),
  return_quantity: 1,
  return_reason: 'Wrong size',
  feedback: [
    {
      _id: ObjectId('6b27c4bf0a18150b71e2cd6e'),
      feedback_id: 407,
      return_id: 207,
      customer_id: 7,
      rating: 3,
      feedback_text: 'Size was incorrect',
      feedback_date: ISODate('2026-05-02T00:00:00.000Z')
    }
  ],
  customer_name: 'Meera More'
}
{
  return_id: 208,
  return_date: ISODate('2026-05-05T00:00:00.000Z'),
  return_quantity: 2,
  return_reason: 'Damaged product',
  feedback: [
    {
      _id: ObjectId('6b27c4bf0a18150b71e2cd6f'),
      feedback_id: 408,
      return_id: 208,
      customer_id: 8,
      rating: 4,
      feedback_text: 'Refund process was acceptable',
      feedback_date: ISODate('2026-05-08T00:00:00.000Z')
    }
  ],
  customer_name: 'Vivek Patil'
}
{
  return_id: 209,
  return_date: ISODate('2026-05-10T00:00:00.000Z'),
  return_quantity: 1,
  return_reason: 'Quality issue',
  feedback: [
    {
      _id: ObjectId('6b27c4bf0a18150b71e2cd70'),
      feedback_id: 409,
      return_id: 209,
      customer_id: 1,
      rating: 2,
      feedback_text: 'Expected better quality',
      feedback_date: ISODate('2026-05-11T00:00:00.000Z')
    }
  ],
  customer_name: 'Aarav Sharma'
}
{
  return_id: 210,
  return_date: ISODate('2026-05-15T00:00:00.000Z'),
  return_quantity: 5,
  return_reason: 'Incorrect item',
  feedback: [
    {
      _id: ObjectId('6b27c4bf0a18150b71e2cd71'),
      feedback_id: 410,
      return_id: 210,
      customer_id: 2,
      rating: 3,
      feedback_text: 'Wrong item delivered',
      feedback_date: ISODate('2026-05-18T00:00:00.000Z')
    }
  ],
  customer_name: 'Priya Patil'
}
{
  return_id: 211,
  return_date: ISODate('2026-05-20T00:00:00.000Z'),
  return_quantity: 1,
  return_reason: 'Not working',
  feedback: [],
  customer_name: 'Rohan Desai'
}
db.product_returns.aggregate([
{$lookup:{from:"refunds",localField:"return_id",foreignField:"return_id",as:"refund"}},
{$unwind:{path:"$refund",preserveNullAndEmptyArrays:true}},
{$project:{_id:0,return_id:1,customer_id:1,return_reason:1,refund_amount:"$refund.refund_amount",refund_status:"$refund.refund_status",refund_date:"$refund.refund_date"}}
]);
{
  return_id: 201,
  customer_id: 1,
  return_reason: 'Damaged product',
  refund_amount: 120000,
  refund_status: 'Completed',
  refund_date: ISODate('2026-04-03T00:00:00.000Z')
}
{
  return_id: 202,
  customer_id: 2,
  return_reason: 'Wrong product',
  refund_amount: 50000,
  refund_status: 'Completed',
  refund_date: ISODate('2026-04-07T00:00:00.000Z')
}
{
  return_id: 203,
  customer_id: 3,
  return_reason: 'Quality issue',
  refund_amount: 8000,
  refund_status: 'Completed',
  refund_date: ISODate('2026-04-12T00:00:00.000Z')
}
{
  return_id: 204,
  customer_id: 4,
  return_reason: 'Damaged product',
  refund_amount: 60000,
  refund_status: 'Pending',
  refund_date: ISODate('2026-04-17T00:00:00.000Z')
}
{
  return_id: 205,
  customer_id: 5,
  return_reason: 'Changed mind',
  refund_amount: 50000,
  refund_status: 'Completed',
  refund_date: ISODate('2026-04-22T00:00:00.000Z')
}
{
  return_id: 206,
  customer_id: 6,
  return_reason: 'Not working',
  refund_amount: 9000,
  refund_status: 'Completed',
  refund_date: ISODate('2026-04-27T00:00:00.000Z')
}
{
  return_id: 207,
  customer_id: 7,
  return_reason: 'Wrong size'
}
{
  return_id: 208,
  customer_id: 8,
  return_reason: 'Damaged product',
  refund_amount: 50000,
  refund_status: 'Completed',
  refund_date: ISODate('2026-05-07T00:00:00.000Z')
}
{
  return_id: 209,
  customer_id: 1,
  return_reason: 'Quality issue'
}
{
  return_id: 210,
  customer_id: 2,
  return_reason: 'Incorrect item',
  refund_amount: 7500,
  refund_status: 'Pending',
  refund_date: ISODate('2026-05-17T00:00:00.000Z')
}
{
  return_id: 211,
  customer_id: 3,
  return_reason: 'Not working',
  refund_amount: 12000,
  refund_status: 'Completed',
  refund_date: ISODate('2026-05-22T00:00:00.000Z')
}
db.sale_items.aggregate([
{$lookup:{from:"products",localField:"product_id",foreignField:"product_id",as:"product"}},
{$unwind:"$product"},
{$lookup:{from:"product_returns",localField:"sale_item_id",foreignField:"sale_item_id",as:"returns"}},
{$project:{_id:0,product_id:1,product_name:"$product.product_name",category:"$product.category",quantity_sold:"$quantity",returns:1,total_returned:{$sum:"$returns.return_quantity"}}}
]);
{
  product_id: 1,
  returns: [
    {
      _id: ObjectId('6b27c4b20a18150b71e2cd54'),
      return_id: 201,
      sale_item_id: 1,
      customer_id: 1,
      store_id: 1,
      employee_id: 2,
      return_date: ISODate('2026-04-01T00:00:00.000Z'),
      return_quantity: 2,
      return_reason: 'Damaged product'
    }
  ],
  product_name: 'Laptop',
  category: 'Electronics',
  quantity_sold: 5,
  total_returned: 2
}
{
  product_id: 3,
  returns: [],
  product_name: 'Headphones',
  category: 'Accessories',
  quantity_sold: 10,
  total_returned: 0
}
{
  product_id: 2,
  returns: [
    {
      _id: ObjectId('6b27c4b20a18150b71e2cd55'),
      return_id: 202,
      sale_item_id: 3,
      customer_id: 2,
      store_id: 2,
      employee_id: 3,
      return_date: ISODate('2026-04-05T00:00:00.000Z'),
      return_quantity: 2,
      return_reason: 'Wrong product'
    }
  ],
  product_name: 'Smartphone',
  category: 'Electronics',
  quantity_sold: 10,
  total_returned: 2
}
{
  product_id: 5,
  returns: [],
  product_name: 'Keyboard',
  category: 'Accessories',
  quantity_sold: 20,
  total_returned: 0
}
{
  product_id: 4,
  returns: [
    {
      _id: ObjectId('6b27c4b20a18150b71e2cd56'),
      return_id: 203,
      sale_item_id: 5,
      customer_id: 3,
      store_id: 3,
      employee_id: 5,
      return_date: ISODate('2026-04-10T00:00:00.000Z'),
      return_quantity: 1,
      return_reason: 'Quality issue'
    }
  ],
  product_name: 'Office Chair',
  category: 'Furniture',
  quantity_sold: 8,
  total_returned: 1
}
{
  product_id: 3,
  returns: [],
  product_name: 'Headphones',
  category: 'Accessories',
  quantity_sold: 10,
  total_returned: 0
}
{
  product_id: 1,
  returns: [
    {
      _id: ObjectId('6b27c4b20a18150b71e2cd57'),
      return_id: 204,
      sale_item_id: 7,
      customer_id: 4,
      store_id: 3,
      employee_id: 6,
      return_date: ISODate('2026-04-15T00:00:00.000Z'),
      return_quantity: 1,
      return_reason: 'Damaged product'
    }
  ],
  product_name: 'Laptop',
  category: 'Electronics',
  quantity_sold: 4,
  total_returned: 1
}
{
  product_id: 2,
  returns: [
    {
      _id: ObjectId('6b27c4b20a18150b71e2cd58'),
      return_id: 205,
      sale_item_id: 8,
      customer_id: 5,
      store_id: 4,
      employee_id: 7,
      return_date: ISODate('2026-04-20T00:00:00.000Z'),
      return_quantity: 2,
      return_reason: 'Changed mind'
    }
  ],
  product_name: 'Smartphone',
  category: 'Electronics',
  quantity_sold: 5,
  total_returned: 2
}
{
  product_id: 6,
  returns: [],
  product_name: 'Monitor',
  category: 'Electronics',
  quantity_sold: 10,
  total_returned: 0
}
{
  product_id: 3,
  returns: [
    {
      _id: ObjectId('6b27c4b20a18150b71e2cd59'),
      return_id: 206,
      sale_item_id: 10,
      customer_id: 6,
      store_id: 1,
      employee_id: 2,
      return_date: ISODate('2026-04-25T00:00:00.000Z'),
      return_quantity: 3,
      return_reason: 'Not working'
    }
  ],
  product_name: 'Headphones',
  category: 'Accessories',
  quantity_sold: 15,
  total_returned: 3
}
{
  product_id: 4,
  returns: [
    {
      _id: ObjectId('6b27c4b20a18150b71e2cd5a'),
      return_id: 207,
      sale_item_id: 11,
      customer_id: 7,
      store_id: 4,
      employee_id: 7,
      return_date: ISODate('2026-05-01T00:00:00.000Z'),
      return_quantity: 1,
      return_reason: 'Wrong size'
    }
  ],
  product_name: 'Office Chair',
  category: 'Furniture',
  quantity_sold: 6,
  total_returned: 1
}
{
  product_id: 2,
  returns: [
    {
      _id: ObjectId('6b27c4b20a18150b71e2cd5b'),
      return_id: 208,
      sale_item_id: 12,
      customer_id: 8,
      store_id: 2,
      employee_id: 3,
      return_date: ISODate('2026-05-05T00:00:00.000Z'),
      return_quantity: 2,
      return_reason: 'Damaged product'
    }
  ],
  product_name: 'Smartphone',
  category: 'Electronics',
  quantity_sold: 8,
  total_returned: 2
}
{
  product_id: 1,
  returns: [
    {
      _id: ObjectId('6b27c4b20a18150b71e2cd5c'),
      return_id: 209,
      sale_item_id: 13,
      customer_id: 1,
      store_id: 2,
      employee_id: 3,
      return_date: ISODate('2026-05-10T00:00:00.000Z'),
      return_quantity: 1,
      return_reason: 'Quality issue'
    }
  ],
  product_name: 'Laptop',
  category: 'Electronics',
  quantity_sold: 3,
  total_returned: 1
}
{
  product_id: 5,
  returns: [
    {
      _id: ObjectId('6b27c4b20a18150b71e2cd5d'),
      return_id: 210,
      sale_item_id: 14,
      customer_id: 2,
      store_id: 3,
      employee_id: 5,
      return_date: ISODate('2026-05-15T00:00:00.000Z'),
      return_quantity: 5,
      return_reason: 'Incorrect item'
    }
  ],
  product_name: 'Keyboard',
  category: 'Accessories',
  quantity_sold: 20,
  total_returned: 5
}
{
  product_id: 6,
  returns: [
    {
      _id: ObjectId('6b27c4b20a18150b71e2cd5e'),
      return_id: 211,
      sale_item_id: 15,
      customer_id: 3,
      store_id: 1,
      employee_id: 2,
      return_date: ISODate('2026-05-20T00:00:00.000Z'),
      return_quantity: 1,
      return_reason: 'Not working'
    }
  ],
  product_name: 'Monitor',
  category: 'Electronics',
  quantity_sold: 5,
  total_returned: 1
}
{
  product_id: 3,
  returns: [],
  product_name: 'Headphones',
  category: 'Accessories',
  quantity_sold: 10,
  total_returned: 0
}



