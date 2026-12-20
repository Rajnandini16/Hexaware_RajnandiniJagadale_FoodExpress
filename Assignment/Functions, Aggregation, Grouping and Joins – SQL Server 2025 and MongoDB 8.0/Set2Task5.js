use("InsuranceDB");
switched to db InsuranceDB
db.claims_notes.drop();
true
db.claims_notes.insertMany([
{claimId:1,policyId:101,claimDate:new Date("2025-06-10"),settlementDate:new Date("2025-06-20"),claimAmount:5000,status:"Approved",damageCategory:"Vehicle Damage",notes:"Minor accident damage"},
{claimId:2,policyId:102,claimDate:new Date("2025-07-15"),settlementDate:new Date("2025-07-25"),claimAmount:3000,status:"Settled",damageCategory:"Medical",notes:"Hospital treatment expenses"},
{claimId:3,policyId:103,claimDate:new Date("2025-09-20"),settlementDate:null,claimAmount:8000,status:"Pending",damageCategory:"Property Damage",notes:"Property inspection pending"},
{claimId:4,policyId:105,claimDate:new Date("2026-03-05"),settlementDate:new Date("2026-03-20"),claimAmount:10000,status:"Settled",damageCategory:"Vehicle Damage",notes:"Major vehicle damage"},
{claimId:5,policyId:106,claimDate:new Date("2026-01-12"),settlementDate:null,claimAmount:4000,status:"Rejected",damageCategory:"Medical",notes:"Claim rejected due to policy conditions"},
{claimId:6,policyId:108,claimDate:new Date("2025-05-15"),settlementDate:new Date("2025-05-30"),claimAmount:6000,status:"Approved",damageCategory:"Property Damage",notes:"Home repair expenses"}
]);
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('6b27b5100a18150b71e2cca5'),
    '1': ObjectId('6b27b5100a18150b71e2cca6'),
    '2': ObjectId('6b27b5100a18150b71e2cca7'),
    '3': ObjectId('6b27b5100a18150b71e2cca8'),
    '4': ObjectId('6b27b5100a18150b71e2cca9'),
    '5': ObjectId('6b27b5100a18150b71e2ccaa')
  }
}
db.claims_notes.aggregate([
{$group:{_id:"$status",TotalClaims:{$sum:1}}},
{$project:{_id:0,ClaimStatus:"$_id",TotalClaims:1}},
{$sort:{TotalClaims:-1}}
]);
{
  TotalClaims: 2,
  ClaimStatus: 'Approved'
}
{
  TotalClaims: 2,
  ClaimStatus: 'Settled'
}
{
  TotalClaims: 1,
  ClaimStatus: 'Rejected'
}
{
  TotalClaims: 1,
  ClaimStatus: 'Pending'
}
db.claims_notes.aggregate([
{$match:{settlementDate:{$ne:null}}},
{$project:{SettlementDays:{$dateDiff:{startDate:"$claimDate",endDate:"$settlementDate",unit:"day"}}}},
{$group:{_id:null,AverageSettlementDays:{$avg:"$SettlementDays"}}},
{$project:{_id:0,AverageSettlementDays:{$round:["$AverageSettlementDays",2]}}}
]);
{
  AverageSettlementDays: 12.5
}
db.claims_notes.aggregate([
{$group:{_id:"$damageCategory",TotalClaims:{$sum:1}}},
{$sort:{TotalClaims:-1}},
{$limit:3},
{$project:{_id:0,DamageCategory:"$_id",TotalClaims:1}}
]);
{
  TotalClaims: 2,
  DamageCategory: 'Property Damage'
}
{
  TotalClaims: 2,
  DamageCategory: 'Vehicle Damage'
}
{
  TotalClaims: 2,
  DamageCategory: 'Medical'
}
InsuranceDB


