use BankBalanceDB
switched to db BankBalanceDB
db.fraud_alerts.insertMany([
    {
        alertId: 101,
        accountId: 1,
        accountHolder: "Rahul Sharma",
        alertType: "Suspicious Withdrawal",
        amount: 50000,
        description: "Unusual high-value withdrawal detected.",
        alertStatus: "New",
        alertDate: new Date()
    },
    {
        alertId: 102,
        accountId: 2,
        accountHolder: "Priya Patil",
        alertType: "Multiple Transactions",
        amount: 30000,
        description: "Multiple transactions detected within a short period.",
        alertStatus: "New",
        alertDate: new Date()
    }
])
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('6b2e1745a5eb25d4e04fa33e'),
    '1': ObjectId('6b2e1745a5eb25d4e04fa33f')
  }
}
db.fraud_alerts.find()
{
  _id: ObjectId('6b2e1745a5eb25d4e04fa33e'),
  alertId: 101,
  accountId: 1,
  accountHolder: 'Rahul Sharma',
  alertType: 'Suspicious Withdrawal',
  amount: 50000,
  description: 'Unusual high-value withdrawal detected.',
  alertStatus: 'New',
  alertDate: ISODate('2026-12-25T07:12:05.439Z')
}
{
  _id: ObjectId('6b2e1745a5eb25d4e04fa33f'),
  alertId: 102,
  accountId: 2,
  accountHolder: 'Priya Patil',
  alertType: 'Multiple Transactions',
  amount: 30000,
  description: 'Multiple transactions detected within a short period.',
  alertStatus: 'New',
  alertDate: ISODate('2026-12-25T07:12:05.439Z')
}
use BankBalanceDB

const changeStream = db.fraud_alerts.watch();

print("Monitoring fraud alerts...");

while (changeStream.hasNext()) {

    const change = changeStream.next();

    if (change.operationType === "insert") {

        const alert = change.fullDocument;

        print("!!! NEW FRAUD ALERT !!!");

        printjson({
            alertId: alert.alertId,
            accountId: alert.accountId,
            accountHolder: alert.accountHolder,
            alertType: alert.alertType,
            amount: alert.amount,
            description: alert.description,
            alertStatus: alert.alertStatus,
            alertDate: alert.alertDate
        });
    }
}
already on db BankBalanceDB
rs0 [direct: primary] BankBalanceDB


