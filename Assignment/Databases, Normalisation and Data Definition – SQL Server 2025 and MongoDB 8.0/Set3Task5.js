use("HospitalClinicalDB");
switched to db HospitalClinicalDB
db.createCollection("ClinicalNotes",{
validator:{
$jsonSchema:{
bsonType:"object",
required:["patientId","doctorId","visitDate","diagnosis","noteType"],
properties:{
patientId:{bsonType:"string"},
doctorId:{bsonType:"string"},
visitDate:{bsonType:"date"},
diagnosis:{bsonType:"string"},
noteType:{bsonType:"string",enum:["Consultation","FollowUp"]},
prescription:{bsonType:"string"},
vitals:{
bsonType:"object",
properties:{
bloodPressure:{bsonType:"string"},
temperature:{bsonType:"double"},
pulse:{bsonType:"int"}
}
},
symptoms:{bsonType:"array",items:{bsonType:"string"}},
followUpDate:{bsonType:"date"},
treatmentPlan:{bsonType:"string"}
}
}
},
validationLevel:"strict",
validationAction:"error"
});
{ ok: 1 }
db.ClinicalNotes.insertMany([
{
patientId:"P001",
doctorId:"D001",
visitDate:new Date("2026-12-10"),
diagnosis:"High Blood Pressure",
noteType:"Consultation",
prescription:"Medicine A",
vitals:{
bloodPressure:"140/90",
temperature:98.6,
pulse:80
}
},
{
patientId:"P002",
doctorId:"D002",
visitDate:new Date("2026-12-12"),
diagnosis:"Migraine",
noteType:"FollowUp",
symptoms:["Headache","Nausea"],
followUpDate:new Date("2026-12-25"),
treatmentPlan:"Continue prescribed medication"
}
]);
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('6b27a4ee0a18150b71e2cc85'),
    '1': ObjectId('6b27a4ee0a18150b71e2cc86')
  }
}
db.ClinicalNotes.find();
{
  _id: ObjectId('6b27a4ee0a18150b71e2cc85'),
  patientId: 'P001',
  doctorId: 'D001',
  visitDate: ISODate('2026-12-10T00:00:00.000Z'),
  diagnosis: 'High Blood Pressure',
  noteType: 'Consultation',
  prescription: 'Medicine A',
  vitals: {
    bloodPressure: '140/90',
    temperature: 98.6,
    pulse: 80
  }
}
{
  _id: ObjectId('6b27a4ee0a18150b71e2cc86'),
  patientId: 'P002',
  doctorId: 'D002',
  visitDate: ISODate('2026-12-12T00:00:00.000Z'),
  diagnosis: 'Migraine',
  noteType: 'FollowUp',
  symptoms: [
    'Headache',
    'Nausea'
  ],
  followUpDate: ISODate('2026-12-25T00:00:00.000Z'),
  treatmentPlan: 'Continue prescribed medication'
}
db.ClinicalNotes.find({diagnosis:"Migraine"});
{
  _id: ObjectId('6b27a4ee0a18150b71e2cc86'),
  patientId: 'P002',
  doctorId: 'D002',
  visitDate: ISODate('2026-12-12T00:00:00.000Z'),
  diagnosis: 'Migraine',
  noteType: 'FollowUp',
  symptoms: [
    'Headache',
    'Nausea'
  ],
  followUpDate: ISODate('2026-12-25T00:00:00.000Z'),
  treatmentPlan: 'Continue prescribed medication'
}
db.ClinicalNotes.updateOne(
{patientId:"P001"},
{$set:{prescription:"Updated Medicine A"}}
);
{
  acknowledged: true,
  insertedId: null,
  matchedCount: 1,
  modifiedCount: 1,
  upsertedCount: 0
}
db.ClinicalNotes.find({patientId:"P001"});
{
  _id: ObjectId('6b27a4ee0a18150b71e2cc85'),
  patientId: 'P001',
  doctorId: 'D001',
  visitDate: ISODate('2026-12-10T00:00:00.000Z'),
  diagnosis: 'High Blood Pressure',
  noteType: 'Consultation',
  prescription: 'Updated Medicine A',
  vitals: {
    bloodPressure: '140/90',
    temperature: 98.6,
    pulse: 80
  }
}
db.ClinicalNotes.deleteOne({patientId:"P002"});
{
  acknowledged: true,
  deletedCount: 1
}
db.ClinicalNotes.find();
{
  _id: ObjectId('6b27a4ee0a18150b71e2cc85'),
  patientId: 'P001',
  doctorId: 'D001',
  visitDate: ISODate('2026-12-10T00:00:00.000Z'),
  diagnosis: 'High Blood Pressure',
  noteType: 'Consultation',
  prescription: 'Updated Medicine A',
  vitals: {
    bloodPressure: '140/90',
    temperature: 98.6,
    pulse: 80
  }
}
HospitalClinicalDB
