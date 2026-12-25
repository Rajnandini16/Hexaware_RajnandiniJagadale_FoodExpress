use HospitalBedDB
switched to db HospitalBedDB
db.ward_alerts.insertMany([
    {
        alertId: 101,
        wardName: "General Ward",
        alertType: "critical",
        message: "Ward bed capacity reached.",
        alertTime: new Date()
    },
    {
        alertId: 102,
        wardName: "ICU Ward",
        alertType: "normal",
        message: "Bed availability updated.",
        alertTime: new Date()
    }
])
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('6b2e186f144a7e25ec439275'),
    '1': ObjectId('6b2e186f144a7e25ec439276')
  }
}
db.ward_alerts.find()
{
  _id: ObjectId('6b2e186f144a7e25ec439275'),
  alertId: 101,
  wardName: 'General Ward',
  alertType: 'critical',
  message: 'Ward bed capacity reached.',
  alertTime: ISODate('2026-12-25T07:17:03.754Z')
}
{
  _id: ObjectId('6b2e186f144a7e25ec439276'),
  alertId: 102,
  wardName: 'ICU Ward',
  alertType: 'normal',
  message: 'Bed availability updated.',
  alertTime: ISODate('2026-12-25T07:17:03.754Z')
}
use HospitalBedDB

const stream = db.ward_alerts.watch();

print("Watching ward alerts...");

while (stream.hasNext()) {

    const alert = stream.next();

    if (
        alert.operationType === "insert" &&
        alert.fullDocument.alertType === "critical"
    ) {
        print("CRITICAL WARD ALERT!");

        print("Ward: " + alert.fullDocument.wardName);

        print("Alert Time: " + alert.fullDocument.alertTime);
    }
}
already on db HospitalBedDB
rs0 [direct: primary] HospitalBedDB


