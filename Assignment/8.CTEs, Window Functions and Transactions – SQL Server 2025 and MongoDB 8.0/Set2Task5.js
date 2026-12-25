use("airline_db");
switched to db airline_db
db.seats.insertMany([
  { _id: "FL101-12A", flightId: "FL101", seatNo: "12A", fare: 8500, status: "AVAILABLE", bookingId: null },
  { _id: "FL101-12B", flightId: "FL101", seatNo: "12B", fare: 8500, status: "AVAILABLE", bookingId: null }
]);
{
  acknowledged: true,
  insertedIds: {
    '0': 'FL101-12A',
    '1': 'FL101-12B'
  }
}
db.bookings.createIndex(
  { flightId: 1, seatNo: 1 },
  { unique: true, partialFilterExpression: { status: "CONFIRMED" } }
);
flightId_1_seatNo_1
const seat = db.seats.findOneAndUpdate(
  { flightId: "FL101", seatNo: "12A", status: "AVAILABLE" },
  { $set: { status: "BOOKED", reservedBy: "P01" } },
  { returnDocument: "after" }
)

if (seat) {
  const res = db.bookings.insertOne({
    flightId: "FL101",
    seatNo: "12A",
    passengerId: "P01",
    passengerName: "Aarav",
    fare: seat.fare,
    status: "CONFIRMED"
  })
  db.seats.updateOne({ _id: seat._id }, { $set: { bookingId: res.insertedId } })
  print("Booked!")
} else {
  print("Seat already taken.")
}
Booked!
db.bookings.aggregate([
  { $match: { status: "CONFIRMED" } },
  {
    $setWindowFields: {
      partitionBy: "$flightId",
      sortBy: { fare: -1 },
      output: {
        rank: { $rank: {} },
        denseRank: { $denseRank: {} },
        runningRevenue: { $sum: "$fare", window: { documents: ["unbounded", "current"] } }
      }
    }
  }
])
{
  _id: ObjectId('6b2e108c875a3949219dc240'),
  flightId: 'FL101',
  seatNo: '12A',
  passengerId: 'P01',
  passengerName: 'Aarav',
  fare: 8500,
  status: 'CONFIRMED',
  rank: 1,
  denseRank: 1,
  runningRevenue: 8500
}
rs0 [direct: primary] airline_db


