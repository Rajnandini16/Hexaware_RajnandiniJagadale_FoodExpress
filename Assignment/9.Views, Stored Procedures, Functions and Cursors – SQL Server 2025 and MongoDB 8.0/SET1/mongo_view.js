use RetailOrderDB
switched to db RetailOrderDB
db.orders.find()
[
    {
        orderId: 101,
        customerId: 1,
        orderStatus: "Pending",
        totalAmount: 2500
    },
    {
        orderId: 102,
        customerId: 2,
        orderStatus: "Completed",
        totalAmount: 4000
    },
    {
        orderId: 103,
        customerId: 1,
        orderStatus: "Pending",
        totalAmount: 1500
    },
    {
        orderId: 104,
        customerId: 3,
        orderStatus: "Cancelled",
        totalAmount: 1000
    }
]
[
  {
    orderId: 101,
    customerId: 1,
    orderStatus: 'Pending',
    totalAmount: 2500
  },
  {
    orderId: 102,
    customerId: 2,
    orderStatus: 'Completed',
    totalAmount: 4000
  },
  {
    orderId: 103,
    customerId: 1,
    orderStatus: 'Pending',
    totalAmount: 1500
  },
  {
    orderId: 104,
    customerId: 3,
    orderStatus: 'Cancelled',
    totalAmount: 1000
  }
]
db.createView(
    "vw_order_status_counts",
    "orders",
    [
        {
            $group: {
                _id: "$orderStatus",
                totalOrders: { $sum: 1 }
            }
        },
        {
            $project: {
                _id: 0,
                orderStatus: "$_id",
                totalOrders: 1
            }
        },
        {
            $sort: {
                orderStatus: 1
            }
        }
    ]
)
{ ok: 1 }
db.vw_order_status_counts.find()
db.getCollectionInfos({
    name: "vw_order_status_counts"
})
[
  {
    name: 'vw_order_status_counts',
    type: 'view',
    options: {
      viewOn: 'orders',
      pipeline: [
        { '$group': { _id: '$orderStatus', totalOrders: { '$sum': 1 } } },
        { '$project': { _id: 0, orderStatus: '$_id', totalOrders: 1 } },
        { '$sort': { orderStatus: 1 } }
      ]
    },
    info: { readOnly: true }
  }
]
rs0 [direct: primary] RetailOrderDB
