use BankFundsDB
switched to db BankFundsDB
db.createCollection("accounts")
db.createCollection("transactions")
{ ok: 1 }
db.accounts.insertMany([
    {
        accountId: 101,
        accountHolder: "Rahul",
        balance: 10000,
        status: "Active"
    },
    {
        accountId: 102,
        accountHolder: "Priya",
        balance: 5000,
        status: "Active"
    },
    {
        accountId: 103,
        accountHolder: "Amit",
        balance: 2000,
        status: "Inactive"
    }
])
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('6b2e121beda182ce34e9872d'),
    '1': ObjectId('6b2e121beda182ce34e9872e'),
    '2': ObjectId('6b2e121beda182ce34e9872f')
  }
}
db.accounts.find(
    {},
    {
        _id: 0,
        accountId: 1,
        accountHolder: 1,
        balance: 1,
        status: 1
    }
)
{
  accountId: 101,
  accountHolder: 'Rahul',
  balance: 10000,
  status: 'Active'
}
{
  accountId: 102,
  accountHolder: 'Priya',
  balance: 5000,
  status: 'Active'
}
{
  accountId: 103,
  accountHolder: 'Amit',
  balance: 2000,
  status: 'Inactive'
}
const session = db.getMongo().startSession();

const bankDB = session.getDatabase("BankFundsDB");

try {
    session.startTransaction();

    const sender = bankDB.accounts.findOne({
        accountId: 101,
        status: "Active",
        balance: { $gte: 2000 }
    });

    const receiver = bankDB.accounts.findOne({
        accountId: 102,
        status: "Active"
    });

    if (!sender) {
        throw new Error("Sender account inactive or insufficient balance");
    }

    if (!receiver) {
        throw new Error("Receiver account inactive or not found");
    }

    // Debit sender
    bankDB.accounts.updateOne(
        { accountId: 101 },
        { $inc: { balance: -2000 } }
    );

    // Credit receiver
    bankDB.accounts.updateOne(
        { accountId: 102 },
        { $inc: { balance: 2000 } }
    );

    // Record transaction
    bankDB.transactions.insertOne({
        fromAccount: 101,
        toAccount: 102,
        amount: 2000,
        transactionType: "Funds Transfer",
        transactionDate: new Date(),
        status: "Completed"
    });

    session.commitTransaction();

    print("Funds transferred successfully!");

} catch (error) {

    session.abortTransaction();

    print("Transaction failed: " + error.message);
    print("All changes rolled back.");

} finally {
    session.endSession();
}
Funds transferred successfully!
db.accounts.find(
    {},
    {
        _id: 0,
        accountId: 1,
        accountHolder: 1,
        balance: 1
    }
)
{
  accountId: 101,
  accountHolder: 'Rahul',
  balance: 8000
}
{
  accountId: 102,
  accountHolder: 'Priya',
  balance: 7000
}
{
  accountId: 103,
  accountHolder: 'Amit',
  balance: 2000
}
db.transactions.find(
    {},
    { _id: 0 }
)
{
  fromAccount: 101,
  toAccount: 102,
  amount: 2000,
  transactionType: 'Funds Transfer',
  transactionDate: ISODate('2026-12-25T06:50:14.908Z'),
  status: 'Completed'
}
const session2 = db.getMongo().startSession();

const bankDB2 = session2.getDatabase("BankFundsDB");

try {
    session2.startTransaction();

    // Debit sender
    bankDB2.accounts.updateOne(
        { accountId: 101 },
        { $inc: { balance: -1000 } }
    );

    print("Amount debited successfully.");

    // Deliberate failure
    throw new Error("Simulated failure after debit");

    // This statement will not execute
    bankDB2.accounts.updateOne(
        { accountId: 102 },
        { $inc: { balance: 1000 } }
    );

    session2.commitTransaction();

} catch (error) {

    session2.abortTransaction();

    print("Error: " + error.message);
    print("Rollback completed.");

} finally {
    session2.endSession();
}
Amount debited successfully.
Error: Simulated failure after debit
Rollback completed.
db.accounts.find(
    {},
    {
        _id: 0,
        accountId: 1,
        balance: 1
    }
)
{
  accountId: 101,
  balance: 8000
}
{
  accountId: 102,
  balance: 7000
}
{
  accountId: 103,
  balance: 2000
}
rs0 [direct: primary] BankFundsDB


