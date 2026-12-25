use RetailPriceAuditDB
switched to db RetailPriceAuditDB
db.products.insertMany([
    {
        productId: 1,
        productName: "Laptop",
        costPrice: 40000,
        sellingPrice: 45000
    },
    {
        productId: 2,
        productName: "Mobile",
        costPrice: 12000,
        sellingPrice: 15000
    },
    {
        productId: 3,
        productName: "Headphones",
        costPrice: 800,
        sellingPrice: 1200
    },
    {
        productId: 4,
        productName: "Keyboard",
        costPrice: 500,
        sellingPrice: 750
    },
    {
        productId: 5,
        productName: "Mouse",
        costPrice: 300,
        sellingPrice: 500
    }
])
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('6b2e163e84438c36561de475'),
    '1': ObjectId('6b2e163e84438c36561de476'),
    '2': ObjectId('6b2e163e84438c36561de477'),
    '3': ObjectId('6b2e163e84438c36561de478'),
    '4': ObjectId('6b2e163e84438c36561de479')
  }
}
db.products.find()
{
  _id: ObjectId('6b2e163e84438c36561de475'),
  productId: 1,
  productName: 'Laptop',
  costPrice: 40000,
  sellingPrice: 45000
}
{
  _id: ObjectId('6b2e163e84438c36561de476'),
  productId: 2,
  productName: 'Mobile',
  costPrice: 12000,
  sellingPrice: 15000
}
{
  _id: ObjectId('6b2e163e84438c36561de477'),
  productId: 3,
  productName: 'Headphones',
  costPrice: 800,
  sellingPrice: 1200
}
{
  _id: ObjectId('6b2e163e84438c36561de478'),
  productId: 4,
  productName: 'Keyboard',
  costPrice: 500,
  sellingPrice: 750
}
{
  _id: ObjectId('6b2e163e84438c36561de479'),
  productId: 5,
  productName: 'Mouse',
  costPrice: 300,
  sellingPrice: 500
}
use RetailPriceAuditDB

const changeStream = db.products.watch();

print("Watching product price changes...");

while (changeStream.hasNext()) {

    const change = changeStream.next();

    if (change.operationType === "update") {

        const updatedFields = change.updateDescription.updatedFields;

        if (updatedFields.sellingPrice !== undefined) {

            print("Product price changed!");

            printjson({
                productId: change.documentKey._id,
                newSellingPrice: updatedFields.sellingPrice,
                changedAt: new Date()
            });
        }
    }
}
already on db RetailPriceAuditDB
use RetailPriceAuditDB

db.products.updateOne(
    { productId: 1 },
    {
        $set: {
            sellingPrice: 48000
        }
    }
)
already on db RetailPriceAuditDB
db.products.updateMany(
    {},
    {
        $inc: {
            sellingPrice: 100
        }
    }
)
{
  acknowledged: true,
  insertedId: null,
  matchedCount: 5,
  modifiedCount: 5,
  upsertedCount: 0
}
db.products.find()
{
  _id: ObjectId('6b2e163e84438c36561de475'),
  productId: 1,
  productName: 'Laptop',
  costPrice: 40000,
  sellingPrice: 45100
}
{
  _id: ObjectId('6b2e163e84438c36561de476'),
  productId: 2,
  productName: 'Mobile',
  costPrice: 12000,
  sellingPrice: 15100
}
{
  _id: ObjectId('6b2e163e84438c36561de477'),
  productId: 3,
  productName: 'Headphones',
  costPrice: 800,
  sellingPrice: 1300
}
{
  _id: ObjectId('6b2e163e84438c36561de478'),
  productId: 4,
  productName: 'Keyboard',
  costPrice: 500,
  sellingPrice: 850
}
{
  _id: ObjectId('6b2e163e84438c36561de479'),
  productId: 5,
  productName: 'Mouse',
  costPrice: 300,
  sellingPrice: 600
}
rs0 [direct: primary] RetailPriceAuditDB


