use("TelecomDB");
switched to db TelecomDB
db.usage_events.drop();
true
db.usage_events.insertMany([
{eventId:1,subscriberId:1,cellTower:"Tower A",eventTime:new Date("2026-11-20T09:10:00"),sessionDuration:300,dataUsedMB:150},
{eventId:2,subscriberId:2,cellTower:"Tower B",eventTime:new Date("2026-11-20T09:25:00"),sessionDuration:420,dataUsedMB:200},
{eventId:3,subscriberId:3,cellTower:"Tower A",eventTime:new Date("2026-11-20T10:15:00"),sessionDuration:600,dataUsedMB:350},
{eventId:4,subscriberId:4,cellTower:"Tower C",eventTime:new Date("2026-11-20T10:35:00"),sessionDuration:240,dataUsedMB:100},
{eventId:5,subscriberId:5,cellTower:"Tower B",eventTime:new Date("2026-11-20T11:05:00"),sessionDuration:360,dataUsedMB:180},
{eventId:6,subscriberId:6,cellTower:"Tower A",eventTime:new Date("2026-11-20T11:20:00"),sessionDuration:720,dataUsedMB:500},
{eventId:7,subscriberId:7,cellTower:"Tower C",eventTime:new Date("2026-11-20T12:10:00"),sessionDuration:480,dataUsedMB:250},
{eventId:8,subscriberId:8,cellTower:"Tower B",eventTime:new Date("2026-11-20T12:45:00"),sessionDuration:300,dataUsedMB:130},
{eventId:9,subscriberId:9,cellTower:"Tower A",eventTime:new Date("2026-11-20T13:15:00"),sessionDuration:540,dataUsedMB:280},
{eventId:10,subscriberId:10,cellTower:"Tower A",eventTime:new Date("2026-11-20T13:40:00"),sessionDuration:660,dataUsedMB:450}
]);
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('6b27b8fe0a18150b71e2ccab'),
    '1': ObjectId('6b27b8fe0a18150b71e2ccac'),
    '2': ObjectId('6b27b8fe0a18150b71e2ccad'),
    '3': ObjectId('6b27b8fe0a18150b71e2ccae'),
    '4': ObjectId('6b27b8fe0a18150b71e2ccaf'),
    '5': ObjectId('6b27b8fe0a18150b71e2ccb0'),
    '6': ObjectId('6b27b8fe0a18150b71e2ccb1'),
    '7': ObjectId('6b27b8fe0a18150b71e2ccb2'),
    '8': ObjectId('6b27b8fe0a18150b71e2ccb3'),
    '9': ObjectId('6b27b8fe0a18150b71e2ccb4')
  }
}
db.usage_events.aggregate([
{$group:{
_id:{$dateToString:{format:"%Y-%m-%d %H:00",date:"$eventTime"}},
TotalSessions:{$sum:1},
TotalDataUsedMB:{$sum:"$dataUsedMB"}
}},
{$project:{_id:0,Hour:"$_id",TotalSessions:1,TotalDataUsedMB:1}},
{$sort:{Hour:1}}
]);
{
  TotalSessions: 2,
  TotalDataUsedMB: 350,
  Hour: '2026-11-20 03:00'
}
{
  TotalSessions: 1,
  TotalDataUsedMB: 350,
  Hour: '2026-11-20 04:00'
}
{
  TotalSessions: 3,
  TotalDataUsedMB: 780,
  Hour: '2026-11-20 05:00'
}
{
  TotalSessions: 1,
  TotalDataUsedMB: 250,
  Hour: '2026-11-20 06:00'
}
{
  TotalSessions: 2,
  TotalDataUsedMB: 410,
  Hour: '2026-11-20 07:00'
}
{
  TotalSessions: 1,
  TotalDataUsedMB: 450,
  Hour: '2026-11-20 08:00'
}
db.usage_events.aggregate([
{$group:{
_id:null,
AverageSessionSeconds:{$avg:"$sessionDuration"}
}},
{$project:{
_id:0,
AverageSessionSeconds:{$round:["$AverageSessionSeconds",2]}
}}
]);
{
  AverageSessionSeconds: 462
}
db.usage_events.aggregate([
{$group:{
_id:"$cellTower",
TotalSessions:{$sum:1},
TotalDataUsedMB:{$sum:"$dataUsedMB"}
}},
{$sort:{TotalSessions:-1,TotalDataUsedMB:-1}},
{$limit:1},
{$project:{
_id:0,
CellTower:"$_id",
TotalSessions:1,
TotalDataUsedMB:1
}}
]);
{
  TotalSessions: 5,
  TotalDataUsedMB: 1730,
  CellTower: 'Tower A'
}
TelecomDB


