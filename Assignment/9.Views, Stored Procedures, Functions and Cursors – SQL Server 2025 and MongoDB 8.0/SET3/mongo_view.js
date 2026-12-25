use TelecomDB
switched to db TelecomDB
db.notification_log.insertMany([
    {
        notificationId: 101,
        subscriberId: 1,
        subscriberName: "Rahul",
        message: "Your balance is below 50.",
        status: "Unread",
        notificationDate: new Date()
    },
    {
        notificationId: 102,
        subscriberId: 1,
        subscriberName: "Rahul",
        message: "Please recharge your account.",
        status: "Unread",
        notificationDate: new Date()
    },
    {
        notificationId: 103,
        subscriberId: 1,
        subscriberName: "Rahul",
        message: "Recharge successful.",
        status: "Read",
        notificationDate: new Date()
    },
    {
        notificationId: 104,
        subscriberId: 2,
        subscriberName: "Priya",
        message: "Your balance is below 50.",
        status: "Unread",
        notificationDate: new Date()
    },
    {
        notificationId: 105,
        subscriberId: 3,
        subscriberName: "Amit",
        message: "Recharge reminder.",
        status: "Read",
        notificationDate: new Date()
    }
])
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('6b2e142732c661f40abcb038'),
    '1': ObjectId('6b2e142732c661f40abcb039'),
    '2': ObjectId('6b2e142732c661f40abcb03a'),
    '3': ObjectId('6b2e142732c661f40abcb03b'),
    '4': ObjectId('6b2e142732c661f40abcb03c')
  }
}
db.createView(
    "vw_unread_notification_count",
    "notification_log",
    [
        {
            $match: {
                status: "Unread"
            }
        },
        {
            $group: {
                _id: "$subscriberId",
                subscriberName: {
                    $first: "$subscriberName"
                },
                unreadCount: {
                    $sum: 1
                }
            }
        },
        {
            $project: {
                _id: 0,
                subscriberId: "$_id",
                subscriberName: 1,
                unreadCount: 1
            }
        },
        {
            $sort: {
                subscriberId: 1
            }
        }
    ]
)
{ ok: 1 }
db.vw_unread_notification_count.find()
{
  subscriberName: 'Rahul',
  unreadCount: 2,
  subscriberId: 1
}
{
  subscriberName: 'Priya',
  unreadCount: 1,
  subscriberId: 2
}
db.getCollectionInfos({
    name: "vw_unread_notification_count"
})
[
  {
    name: 'vw_unread_notification_count',
    type: 'view',
    options: {
      viewOn: 'notification_log',
      pipeline: [
        { '$match': { status: 'Unread' } },
        {
          '$group': {
            _id: '$subscriberId',
            subscriberName: { '$first': '$subscriberName' },
            unreadCount: { '$sum': 1 }
          }
        },
        {
          '$project': { _id: 0, subscriberId: '$_id', subscriberName: 1, unreadCount: 1 }
        },
        { '$sort': { subscriberId: 1 } }
      ]
    },
    info: { readOnly: true }
  }
]
rs0 [direct: primary] TelecomDB


