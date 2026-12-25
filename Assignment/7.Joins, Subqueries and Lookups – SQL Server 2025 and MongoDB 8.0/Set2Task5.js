db.loans.aggregate([
{
$lookup:{
from:"repayments",
localField:"loan_id",
foreignField:"loan_id",
as:"repayment_details"
}
}
]);
{
  _id: ObjectId('6b27c1100a18150b71e2ccfb'),
  loan_id: 101,
  customer_id: 1,
  branch_id: 1,
  loan_amount: 500000,
  interest_rate: 8.5,
  loan_date: ISODate('2025-01-10T00:00:00.000Z'),
  due_date: ISODate('2026-12-01T00:00:00.000Z'),
  total_installments: 36,
  paid_installments: 25,
  overdue_installments: 4,
  status: 'Active',
  repayment_details: [
    {
      _id: ObjectId('6b27c1170a18150b71e2cd05'),
      repayment_id: 1,
      loan_id: 101,
      repayment_date: ISODate('2026-10-10T00:00:00.000Z'),
      amount: 15000
    },
    {
      _id: ObjectId('6b27c1170a18150b71e2cd06'),
      repayment_id: 2,
      loan_id: 101,
      repayment_date: ISODate('2026-11-10T00:00:00.000Z'),
      amount: 15000
    },
    {
      _id: ObjectId('6b27c1170a18150b71e2cd07'),
      repayment_id: 3,
      loan_id: 101,
      repayment_date: ISODate('2026-12-10T00:00:00.000Z'),
      amount: 15000
    }
  ]
}
{
  _id: ObjectId('6b27c1100a18150b71e2ccfc'),
  loan_id: 102,
  customer_id: 1,
  branch_id: 2,
  loan_amount: 300000,
  interest_rate: 9,
  loan_date: ISODate('2025-03-15T00:00:00.000Z'),
  due_date: ISODate('2026-12-15T00:00:00.000Z'),
  total_installments: 24,
  paid_installments: 18,
  overdue_installments: 1,
  status: 'Active',
  repayment_details: [
    {
      _id: ObjectId('6b27c1170a18150b71e2cd08'),
      repayment_id: 4,
      loan_id: 102,
      repayment_date: ISODate('2026-08-15T00:00:00.000Z'),
      amount: 12000
    },
    {
      _id: ObjectId('6b27c1170a18150b71e2cd09'),
      repayment_id: 5,
      loan_id: 102,
      repayment_date: ISODate('2026-09-15T00:00:00.000Z'),
      amount: 12000
    }
  ]
}
{
  _id: ObjectId('6b27c1100a18150b71e2ccfd'),
  loan_id: 103,
  customer_id: 2,
  branch_id: 1,
  loan_amount: 700000,
  interest_rate: 8,
  loan_date: ISODate('2025-02-20T00:00:00.000Z'),
  due_date: ISODate('2026-11-30T00:00:00.000Z'),
  total_installments: 36,
  paid_installments: 20,
  overdue_installments: 2,
  status: 'Active',
  repayment_details: [
    {
      _id: ObjectId('6b27c1170a18150b71e2cd0a'),
      repayment_id: 6,
      loan_id: 103,
      repayment_date: ISODate('2026-11-05T00:00:00.000Z'),
      amount: 20000
    }
  ]
}
{
  _id: ObjectId('6b27c1100a18150b71e2ccfe'),
  loan_id: 104,
  customer_id: 3,
  branch_id: 2,
  loan_amount: 250000,
  interest_rate: 9.5,
  loan_date: ISODate('2025-04-12T00:00:00.000Z'),
  due_date: ISODate('2026-12-10T00:00:00.000Z'),
  total_installments: 24,
  paid_installments: 15,
  overdue_installments: 0,
  status: 'Active',
  repayment_details: [
    {
      _id: ObjectId('6b27c1170a18150b71e2cd0b'),
      repayment_id: 7,
      loan_id: 104,
      repayment_date: ISODate('2026-12-05T00:00:00.000Z'),
      amount: 10000
    }
  ]
}
{
  _id: ObjectId('6b27c1100a18150b71e2ccff'),
  loan_id: 105,
  customer_id: 4,
  branch_id: 3,
  loan_amount: 400000,
  interest_rate: 8.75,
  loan_date: ISODate('2025-05-18T00:00:00.000Z'),
  due_date: ISODate('2026-10-15T00:00:00.000Z'),
  total_installments: 36,
  paid_installments: 20,
  overdue_installments: 5,
  status: 'Active',
  repayment_details: [
    {
      _id: ObjectId('6b27c1170a18150b71e2cd0c'),
      repayment_id: 8,
      loan_id: 105,
      repayment_date: ISODate('2026-09-10T00:00:00.000Z'),
      amount: 14000
    },
    {
      _id: ObjectId('6b27c1170a18150b71e2cd0d'),
      repayment_id: 9,
      loan_id: 105,
      repayment_date: ISODate('2026-10-10T00:00:00.000Z'),
      amount: 14000
    }
  ]
}
{
  _id: ObjectId('6b27c1100a18150b71e2cd00'),
  loan_id: 106,
  customer_id: 5,
  branch_id: 3,
  loan_amount: 600000,
  interest_rate: 8.25,
  loan_date: ISODate('2025-06-22T00:00:00.000Z'),
  due_date: ISODate('2026-12-20T00:00:00.000Z'),
  total_installments: 36,
  paid_installments: 22,
  overdue_installments: 1,
  status: 'Active',
  repayment_details: [
    {
      _id: ObjectId('6b27c1170a18150b71e2cd0e'),
      repayment_id: 10,
      loan_id: 106,
      repayment_date: ISODate('2026-12-01T00:00:00.000Z'),
      amount: 18000
    }
  ]
}
{
  _id: ObjectId('6b27c1100a18150b71e2cd01'),
  loan_id: 107,
  customer_id: 6,
  branch_id: 1,
  loan_amount: 350000,
  interest_rate: 9,
  loan_date: ISODate('2025-07-10T00:00:00.000Z'),
  due_date: ISODate('2026-11-20T00:00:00.000Z'),
  total_installments: 24,
  paid_installments: 12,
  overdue_installments: 0,
  status: 'Active',
  repayment_details: [
    {
      _id: ObjectId('6b27c1170a18150b71e2cd0f'),
      repayment_id: 11,
      loan_id: 107,
      repayment_date: ISODate('2026-11-15T00:00:00.000Z'),
      amount: 11000
    }
  ]
}
{
  _id: ObjectId('6b27c1100a18150b71e2cd02'),
  loan_id: 108,
  customer_id: 7,
  branch_id: 4,
  loan_amount: 450000,
  interest_rate: 8.5,
  loan_date: ISODate('2025-08-05T00:00:00.000Z'),
  due_date: ISODate('2026-12-05T00:00:00.000Z'),
  total_installments: 36,
  paid_installments: 16,
  overdue_installments: 3,
  status: 'Active',
  repayment_details: [
    {
      _id: ObjectId('6b27c1170a18150b71e2cd10'),
      repayment_id: 12,
      loan_id: 108,
      repayment_date: ISODate('2026-10-20T00:00:00.000Z'),
      amount: 13000
    }
  ]
}
{
  _id: ObjectId('6b27c1100a18150b71e2cd03'),
  loan_id: 109,
  customer_id: 8,
  branch_id: 2,
  loan_amount: 550000,
  interest_rate: 8,
  loan_date: ISODate('2025-09-14T00:00:00.000Z'),
  due_date: ISODate('2026-12-18T00:00:00.000Z'),
  total_installments: 36,
  paid_installments: 14,
  overdue_installments: 2,
  status: 'Active',
  repayment_details: [
    {
      _id: ObjectId('6b27c1170a18150b71e2cd11'),
      repayment_id: 13,
      loan_id: 109,
      repayment_date: ISODate('2026-08-18T00:00:00.000Z'),
      amount: 16000
    }
  ]
}
{
  _id: ObjectId('6b27c1100a18150b71e2cd04'),
  loan_id: 110,
  customer_id: 2,
  branch_id: 3,
  loan_amount: 200000,
  interest_rate: 10,
  loan_date: ISODate('2025-10-01T00:00:00.000Z'),
  due_date: ISODate('2026-12-22T00:00:00.000Z'),
  total_installments: 24,
  paid_installments: 10,
  overdue_installments: 0,
  status: 'Active',
  repayment_details: [
    {
      _id: ObjectId('6b27c1170a18150b71e2cd12'),
      repayment_id: 14,
      loan_id: 110,
      repayment_date: ISODate('2026-12-12T00:00:00.000Z'),
      amount: 9000
    }
  ]
}
db.loans.aggregate([
{
$lookup:{
from:"repayments",
let:{loanId:"$loan_id"},
pipeline:[
{
$match:{
$expr:{$eq:["$loan_id","$$loanId"]}
}
},
{
$sort:{repayment_date:-1}
},
{
$limit:1
}
],
as:"last_repayment"
}
},
{
$unwind:{
path:"$last_repayment",
preserveNullAndEmptyArrays:true
}
}
]);
{
  _id: ObjectId('6b27c1100a18150b71e2ccfb'),
  loan_id: 101,
  customer_id: 1,
  branch_id: 1,
  loan_amount: 500000,
  interest_rate: 8.5,
  loan_date: ISODate('2025-01-10T00:00:00.000Z'),
  due_date: ISODate('2026-12-01T00:00:00.000Z'),
  total_installments: 36,
  paid_installments: 25,
  overdue_installments: 4,
  status: 'Active',
  last_repayment: {
    _id: ObjectId('6b27c1170a18150b71e2cd07'),
    repayment_id: 3,
    loan_id: 101,
    repayment_date: ISODate('2026-12-10T00:00:00.000Z'),
    amount: 15000
  }
}
{
  _id: ObjectId('6b27c1100a18150b71e2ccfc'),
  loan_id: 102,
  customer_id: 1,
  branch_id: 2,
  loan_amount: 300000,
  interest_rate: 9,
  loan_date: ISODate('2025-03-15T00:00:00.000Z'),
  due_date: ISODate('2026-12-15T00:00:00.000Z'),
  total_installments: 24,
  paid_installments: 18,
  overdue_installments: 1,
  status: 'Active',
  last_repayment: {
    _id: ObjectId('6b27c1170a18150b71e2cd09'),
    repayment_id: 5,
    loan_id: 102,
    repayment_date: ISODate('2026-09-15T00:00:00.000Z'),
    amount: 12000
  }
}
{
  _id: ObjectId('6b27c1100a18150b71e2ccfd'),
  loan_id: 103,
  customer_id: 2,
  branch_id: 1,
  loan_amount: 700000,
  interest_rate: 8,
  loan_date: ISODate('2025-02-20T00:00:00.000Z'),
  due_date: ISODate('2026-11-30T00:00:00.000Z'),
  total_installments: 36,
  paid_installments: 20,
  overdue_installments: 2,
  status: 'Active',
  last_repayment: {
    _id: ObjectId('6b27c1170a18150b71e2cd0a'),
    repayment_id: 6,
    loan_id: 103,
    repayment_date: ISODate('2026-11-05T00:00:00.000Z'),
    amount: 20000
  }
}
{
  _id: ObjectId('6b27c1100a18150b71e2ccfe'),
  loan_id: 104,
  customer_id: 3,
  branch_id: 2,
  loan_amount: 250000,
  interest_rate: 9.5,
  loan_date: ISODate('2025-04-12T00:00:00.000Z'),
  due_date: ISODate('2026-12-10T00:00:00.000Z'),
  total_installments: 24,
  paid_installments: 15,
  overdue_installments: 0,
  status: 'Active',
  last_repayment: {
    _id: ObjectId('6b27c1170a18150b71e2cd0b'),
    repayment_id: 7,
    loan_id: 104,
    repayment_date: ISODate('2026-12-05T00:00:00.000Z'),
    amount: 10000
  }
}
{
  _id: ObjectId('6b27c1100a18150b71e2ccff'),
  loan_id: 105,
  customer_id: 4,
  branch_id: 3,
  loan_amount: 400000,
  interest_rate: 8.75,
  loan_date: ISODate('2025-05-18T00:00:00.000Z'),
  due_date: ISODate('2026-10-15T00:00:00.000Z'),
  total_installments: 36,
  paid_installments: 20,
  overdue_installments: 5,
  status: 'Active',
  last_repayment: {
    _id: ObjectId('6b27c1170a18150b71e2cd0d'),
    repayment_id: 9,
    loan_id: 105,
    repayment_date: ISODate('2026-10-10T00:00:00.000Z'),
    amount: 14000
  }
}
{
  _id: ObjectId('6b27c1100a18150b71e2cd00'),
  loan_id: 106,
  customer_id: 5,
  branch_id: 3,
  loan_amount: 600000,
  interest_rate: 8.25,
  loan_date: ISODate('2025-06-22T00:00:00.000Z'),
  due_date: ISODate('2026-12-20T00:00:00.000Z'),
  total_installments: 36,
  paid_installments: 22,
  overdue_installments: 1,
  status: 'Active',
  last_repayment: {
    _id: ObjectId('6b27c1170a18150b71e2cd0e'),
    repayment_id: 10,
    loan_id: 106,
    repayment_date: ISODate('2026-12-01T00:00:00.000Z'),
    amount: 18000
  }
}
{
  _id: ObjectId('6b27c1100a18150b71e2cd01'),
  loan_id: 107,
  customer_id: 6,
  branch_id: 1,
  loan_amount: 350000,
  interest_rate: 9,
  loan_date: ISODate('2025-07-10T00:00:00.000Z'),
  due_date: ISODate('2026-11-20T00:00:00.000Z'),
  total_installments: 24,
  paid_installments: 12,
  overdue_installments: 0,
  status: 'Active',
  last_repayment: {
    _id: ObjectId('6b27c1170a18150b71e2cd0f'),
    repayment_id: 11,
    loan_id: 107,
    repayment_date: ISODate('2026-11-15T00:00:00.000Z'),
    amount: 11000
  }
}
{
  _id: ObjectId('6b27c1100a18150b71e2cd02'),
  loan_id: 108,
  customer_id: 7,
  branch_id: 4,
  loan_amount: 450000,
  interest_rate: 8.5,
  loan_date: ISODate('2025-08-05T00:00:00.000Z'),
  due_date: ISODate('2026-12-05T00:00:00.000Z'),
  total_installments: 36,
  paid_installments: 16,
  overdue_installments: 3,
  status: 'Active',
  last_repayment: {
    _id: ObjectId('6b27c1170a18150b71e2cd10'),
    repayment_id: 12,
    loan_id: 108,
    repayment_date: ISODate('2026-10-20T00:00:00.000Z'),
    amount: 13000
  }
}
{
  _id: ObjectId('6b27c1100a18150b71e2cd03'),
  loan_id: 109,
  customer_id: 8,
  branch_id: 2,
  loan_amount: 550000,
  interest_rate: 8,
  loan_date: ISODate('2025-09-14T00:00:00.000Z'),
  due_date: ISODate('2026-12-18T00:00:00.000Z'),
  total_installments: 36,
  paid_installments: 14,
  overdue_installments: 2,
  status: 'Active',
  last_repayment: {
    _id: ObjectId('6b27c1170a18150b71e2cd11'),
    repayment_id: 13,
    loan_id: 109,
    repayment_date: ISODate('2026-08-18T00:00:00.000Z'),
    amount: 16000
  }
}
{
  _id: ObjectId('6b27c1100a18150b71e2cd04'),
  loan_id: 110,
  customer_id: 2,
  branch_id: 3,
  loan_amount: 200000,
  interest_rate: 10,
  loan_date: ISODate('2025-10-01T00:00:00.000Z'),
  due_date: ISODate('2026-12-22T00:00:00.000Z'),
  total_installments: 24,
  paid_installments: 10,
  overdue_installments: 0,
  status: 'Active',
  last_repayment: {
    _id: ObjectId('6b27c1170a18150b71e2cd12'),
    repayment_id: 14,
    loan_id: 110,
    repayment_date: ISODate('2026-12-12T00:00:00.000Z'),
    amount: 9000
  }
}
BankLoanDB
Selection deleted


