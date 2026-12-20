use("BankActivityDB");

db.createCollection("CustomerActivity", {
    capped: true,
    size: 1048576,
    max: 1000
});
{ ok: 1 }
db.CustomerActivity.insertMany([
    {customerId: "C001", eventType: "Login", activity: "Mobile login", eventTime: new Date("2026-12-01T09:00:00Z")},
    {customerId: "C002", eventType: "Login", activity: "Web login", eventTime: new Date("2026-12-01T09:15:00Z")},
    {customerId: "C001", eventType: "Transfer", activity: "Fund transfer", eventTime: new Date("2026-12-02T10:00:00Z")},
    {customerId: "C003", eventType: "Login", activity: "Mobile login", eventTime: new Date("2026-12-02T11:00:00Z")},
    {customerId: "C001", eventType: "Login", activity: "Web login", eventTime: new Date("2026-12-03T08:30:00Z")},
    {customerId: "C002", eventType: "Payment", activity: "Bill payment", eventTime: new Date("2026-12-03T12:00:00Z")},
    {customerId: "C001", eventType: "Login", activity: "Mobile login", eventTime: new Date("2026-12-04T09:30:00Z")},
    {customerId: "C004", eventType: "Login", activity: "Web login", eventTime: new Date("2026-12-04T10:00:00Z")},
    {customerId: "C001", eventType: "BalanceCheck", activity: "Checked balance", eventTime: new Date("2026-12-05T11:00:00Z")},
    {customerId: "C001", eventType: "Login", activity: "Mobile login", eventTime: new Date("2026-12-06T08:00:00Z")},
    {customerId: "C003", eventType: "Transfer", activity: "Fund transfer", eventTime: new Date("2026-12-06T13:00:00Z")},
    {customerId: "C001", eventType: "Login", activity: "Web login", eventTime: new Date("2026-12-07T09:00:00Z")},
    {customerId: "C002", eventType: "Login", activity: "Mobile login", eventTime: new Date("2026-12-08T10:00:00Z")},
    {customerId: "C001", eventType: "Login", activity: "Mobile login", eventTime: new Date("2026-12-09T08:45:00Z")},
    {customerId: "C004", eventType: "Payment", activity: "Bill payment", eventTime: new Date("2026-12-09T12:00:00Z")},
    {customerId: "C001", eventType: "Login", activity: "Web login", eventTime: new Date("2026-12-10T09:15:00Z")},
    {customerId: "C003", eventType: "Login", activity: "Web login", eventTime: new Date("2026-12-10T11:00:00Z")},
    {customerId: "C001", eventType: "Transfer", activity: "Fund transfer", eventTime: new Date("2026-12-11T14:00:00Z")},
    {customerId: "C001", eventType: "Login", activity: "Mobile login", eventTime: new Date("2026-12-12T08:30:00Z")},
    {customerId: "C002", eventType: "Login", activity: "Web login", eventTime: new Date("2026-12-12T10:00:00Z")}
]);
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('6b279ba1c05b4bff4acca428'),
    '1': ObjectId('6b279ba1c05b4bff4acca429'),
    '2': ObjectId('6b279ba1c05b4bff4acca42a'),
    '3': ObjectId('6b279ba1c05b4bff4acca42b'),
    '4': ObjectId('6b279ba1c05b4bff4acca42c'),
    '5': ObjectId('6b279ba1c05b4bff4acca42d'),
    '6': ObjectId('6b279ba1c05b4bff4acca42e'),
    '7': ObjectId('6b279ba1c05b4bff4acca42f'),
    '8': ObjectId('6b279ba1c05b4bff4acca430'),
    '9': ObjectId('6b279ba1c05b4bff4acca431'),
    '10': ObjectId('6b279ba1c05b4bff4acca432'),
    '11': ObjectId('6b279ba1c05b4bff4acca433'),
    '12': ObjectId('6b279ba1c05b4bff4acca434'),
    '13': ObjectId('6b279ba1c05b4bff4acca435'),
    '14': ObjectId('6b279ba1c05b4bff4acca436'),
    '15': ObjectId('6b279ba1c05b4bff4acca437'),
    '16': ObjectId('6b279ba1c05b4bff4acca438'),
    '17': ObjectId('6b279ba1c05b4bff4acca439'),
    '18': ObjectId('6b279ba1c05b4bff4acca43a'),
    '19': ObjectId('6b279ba1c05b4bff4acca43b')
  }
}
db.CustomerActivity.find();
{
  _id: ObjectId('6b279ba1c05b4bff4acca428'),
  customerId: 'C001',
  eventType: 'Login',
  activity: 'Mobile login',
  eventTime: ISODate('2026-12-01T09:00:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca429'),
  customerId: 'C002',
  eventType: 'Login',
  activity: 'Web login',
  eventTime: ISODate('2026-12-01T09:15:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca42a'),
  customerId: 'C001',
  eventType: 'Transfer',
  activity: 'Fund transfer',
  eventTime: ISODate('2026-12-02T10:00:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca42b'),
  customerId: 'C003',
  eventType: 'Login',
  activity: 'Mobile login',
  eventTime: ISODate('2026-12-02T11:00:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca42c'),
  customerId: 'C001',
  eventType: 'Login',
  activity: 'Web login',
  eventTime: ISODate('2026-12-03T08:30:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca42d'),
  customerId: 'C002',
  eventType: 'Payment',
  activity: 'Bill payment',
  eventTime: ISODate('2026-12-03T12:00:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca42e'),
  customerId: 'C001',
  eventType: 'Login',
  activity: 'Mobile login',
  eventTime: ISODate('2026-12-04T09:30:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca42f'),
  customerId: 'C004',
  eventType: 'Login',
  activity: 'Web login',
  eventTime: ISODate('2026-12-04T10:00:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca430'),
  customerId: 'C001',
  eventType: 'BalanceCheck',
  activity: 'Checked balance',
  eventTime: ISODate('2026-12-05T11:00:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca431'),
  customerId: 'C001',
  eventType: 'Login',
  activity: 'Mobile login',
  eventTime: ISODate('2026-12-06T08:00:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca432'),
  customerId: 'C003',
  eventType: 'Transfer',
  activity: 'Fund transfer',
  eventTime: ISODate('2026-12-06T13:00:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca433'),
  customerId: 'C001',
  eventType: 'Login',
  activity: 'Web login',
  eventTime: ISODate('2026-12-07T09:00:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca434'),
  customerId: 'C002',
  eventType: 'Login',
  activity: 'Mobile login',
  eventTime: ISODate('2026-12-08T10:00:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca435'),
  customerId: 'C001',
  eventType: 'Login',
  activity: 'Mobile login',
  eventTime: ISODate('2026-12-09T08:45:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca436'),
  customerId: 'C004',
  eventType: 'Payment',
  activity: 'Bill payment',
  eventTime: ISODate('2026-12-09T12:00:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca437'),
  customerId: 'C001',
  eventType: 'Login',
  activity: 'Web login',
  eventTime: ISODate('2026-12-10T09:15:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca438'),
  customerId: 'C003',
  eventType: 'Login',
  activity: 'Web login',
  eventTime: ISODate('2026-12-10T11:00:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca439'),
  customerId: 'C001',
  eventType: 'Transfer',
  activity: 'Fund transfer',
  eventTime: ISODate('2026-12-11T14:00:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca43a'),
  customerId: 'C001',
  eventType: 'Login',
  activity: 'Mobile login',
  eventTime: ISODate('2026-12-12T08:30:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca43b'),
  customerId: 'C002',
  eventType: 'Login',
  activity: 'Web login',
  eventTime: ISODate('2026-12-12T10:00:00.000Z')
}
db.CustomerActivity.find({
    customerId: "C001",
    eventType: "Login"
})
.sort({eventTime: -1})
.limit(5);
{
  _id: ObjectId('6b279ba1c05b4bff4acca43a'),
  customerId: 'C001',
  eventType: 'Login',
  activity: 'Mobile login',
  eventTime: ISODate('2026-12-12T08:30:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca437'),
  customerId: 'C001',
  eventType: 'Login',
  activity: 'Web login',
  eventTime: ISODate('2026-12-10T09:15:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca435'),
  customerId: 'C001',
  eventType: 'Login',
  activity: 'Mobile login',
  eventTime: ISODate('2026-12-09T08:45:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca433'),
  customerId: 'C001',
  eventType: 'Login',
  activity: 'Web login',
  eventTime: ISODate('2026-12-07T09:00:00.000Z')
}
{
  _id: ObjectId('6b279ba1c05b4bff4acca431'),
  customerId: 'C001',
  eventType: 'Login',
  activity: 'Mobile login',
  eventTime: ISODate('2026-12-06T08:00:00.000Z')
}
db.getCollectionInfos({
    name: "CustomerActivity"
});
[
  {
    name: 'CustomerActivity',
    type: 'collection',
    options: { capped: true, size: 1048576, max: 1000 },
    info: { readOnly: false, uuid: UUID('24069504-b086-46a9-8cae-4f97e611eb66') },
    idIndex: { v: 2, key: { _id: 1 }, name: '_id_' }
  }
]
BankActivityDB
Selection deleted
