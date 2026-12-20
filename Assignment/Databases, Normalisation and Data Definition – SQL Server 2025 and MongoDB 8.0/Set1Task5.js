use("RetailInventoryDB")
switched to db RetailInventoryDB
db["Reviews"].find()
db.Reviews.insertMany([
    {
        productSKU: "P101",
        customerName: "Raj",
        rating: NumberInt(5),
        review: "Excellent laptop",
        reviewDate: new Date()
    },
    {
        productSKU: "P102",
        customerName: "Priya",
        rating: NumberInt(4),
        review: "Good smartphone",
        reviewDate: new Date()
    },
    {
        productSKU: "P103",
        customerName: "Amit",
        rating: NumberInt(3),
        review: "Average quality",
        reviewDate: new Date()
    },
    {
        productSKU: "P104",
        customerName: "Sneha",
        rating: NumberInt(5),
        review: "Very comfortable chair",
        reviewDate: new Date()
    },
    {
        productSKU: "P105",
        customerName: "Rahul",
        rating: NumberInt(4),
        review: "Useful book",
        reviewDate: new Date()
    }
]);
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('6b27932e45455538b862f55a'),
    '1': ObjectId('6b27932e45455538b862f55b'),
    '2': ObjectId('6b27932e45455538b862f55c'),
    '3': ObjectId('6b27932e45455538b862f55d'),
    '4': ObjectId('6b27932e45455538b862f55e')
  }
}
db.Reviews.find()
{
  _id: ObjectId('6b27932e45455538b862f55a'),
  productSKU: 'P101',
  customerName: 'Raj',
  rating: 5,
  review: 'Excellent laptop',
  reviewDate: ISODate('2026-12-20T08:34:54.214Z')
}
{
  _id: ObjectId('6b27932e45455538b862f55b'),
  productSKU: 'P102',
  customerName: 'Priya',
  rating: 4,
  review: 'Good smartphone',
  reviewDate: ISODate('2026-12-20T08:34:54.214Z')
}
{
  _id: ObjectId('6b27932e45455538b862f55c'),
  productSKU: 'P103',
  customerName: 'Amit',
  rating: 3,
  review: 'Average quality',
  reviewDate: ISODate('2026-12-20T08:34:54.214Z')
}
{
  _id: ObjectId('6b27932e45455538b862f55d'),
  productSKU: 'P104',
  customerName: 'Sneha',
  rating: 5,
  review: 'Very comfortable chair',
  reviewDate: ISODate('2026-12-20T08:34:54.214Z')
}
{
  _id: ObjectId('6b27932e45455538b862f55e'),
  productSKU: 'P105',
  customerName: 'Rahul',
  rating: 4,
  review: 'Useful book',
  reviewDate: ISODate('2026-12-20T08:34:54.214Z')
}
db.Reviews.updateOne(
    { customerName: "Raj" },
    { $set: { review: "Excellent laptop" } }
)
{
  acknowledged: true,
  insertedId: null,
  matchedCount: 1,
  modifiedCount: 0,
  upsertedCount: 0
}
db.Reviews.deleteOne({ customerName: "Amit" })
{
  acknowledged: true,
  deletedCount: 1
}
db.Reviews.find()
{
  _id: ObjectId('6b27932e45455538b862f55a'),
  productSKU: 'P101',
  customerName: 'Raj',
  rating: 5,
  review: 'Excellent laptop',
  reviewDate: ISODate('2026-12-20T08:34:54.214Z')
}
{
  _id: ObjectId('6b27932e45455538b862f55b'),
  productSKU: 'P102',
  customerName: 'Priya',
  rating: 4,
  review: 'Good smartphone',
  reviewDate: ISODate('2026-12-20T08:34:54.214Z')
}
{
  _id: ObjectId('6b27932e45455538b862f55d'),
  productSKU: 'P104',
  customerName: 'Sneha',
  rating: 5,
  review: 'Very comfortable chair',
  reviewDate: ISODate('2026-12-20T08:34:54.214Z')
}
{
  _id: ObjectId('6b27932e45455538b862f55e'),
  productSKU: 'P105',
  customerName: 'Rahul',
  rating: 4,
  review: 'Useful book',
  reviewDate: ISODate('2026-12-20T08:34:54.214Z')
}
db.runCommand({
    collMod: "Reviews",
    validator: {
        $jsonSchema: {
            bsonType: "object",
            required: ["productSKU", "customerName", "rating", "review"],
            properties: {
                productSKU: { bsonType: "string" },
                customerName: { bsonType: "string" },
                rating: {
                    bsonType: "int",
                    minimum: 1,
                    maximum: 5
                },
                review: { bsonType: "string" },
                reviewDate: { bsonType: "date" }
            }
        }
    }
})
{ ok: 1 }
db.Reviews.insertOne({
    productSKU: "P106",
    customerName: "Neha",
    rating: NumberInt(5),
    review: "Very good product",
    reviewDate: new Date()
})
{
  acknowledged: true,
  insertedId: ObjectId('6b27946a45455538b862f55f')
}
db.Reviews.insertOne({
    productSKU: "P107",
    customerName: "Amit",
    rating: NumberInt(8),
    review: "Good product"
})
MongoServerError: Document failed validation
RetailInventoryDB
