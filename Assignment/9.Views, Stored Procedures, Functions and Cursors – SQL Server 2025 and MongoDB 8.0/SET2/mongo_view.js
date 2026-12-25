use InsuranceDB
switched to db InsuranceDB
db.customer_communications.insertMany([
    {
        communicationId: 101,
        customerId: 1,
        customerName: "Rahul",
        communicationType: "Complaint",
        subject: "Premium payment issue",
        message: "Premium amount was deducted twice.",
        status: "Unresolved",
        communicationDate: new Date()
    },
    {
        communicationId: 102,
        customerId: 2,
        customerName: "Priya",
        communicationType: "Complaint",
        subject: "Policy renewal issue",
        message: "Unable to renew my insurance policy.",
        status: "Resolved",
        communicationDate: new Date()
    },
    {
        communicationId: 103,
        customerId: 3,
        customerName: "Amit",
        communicationType: "Complaint",
        subject: "Claim delay",
        message: "My insurance claim is still pending.",
        status: "Unresolved",
        communicationDate: new Date()
    },
    {
        communicationId: 104,
        customerId: 1,
        customerName: "Rahul",
        communicationType: "Enquiry",
        subject: "Policy details",
        message: "Need information about policy coverage.",
        status: "Open",
        communicationDate: new Date()
    }
])
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('6b2e13c2fe94afc7be6bda0b'),
    '1': ObjectId('6b2e13c2fe94afc7be6bda0c'),
    '2': ObjectId('6b2e13c2fe94afc7be6bda0d'),
    '3': ObjectId('6b2e13c2fe94afc7be6bda0e')
  }
}
db.createView(
    "vw_unresolved_complaints",
    "customer_communications",
    [
        {
            $match: {
                communicationType: "Complaint",
                status: "Unresolved"
            }
        },
        {
            $project: {
                _id: 0,
                communicationId: 1,
                customerId: 1,
                customerName: 1,
                subject: 1,
                message: 1,
                status: 1,
                communicationDate: 1
            }
        }
    ]
)
{ ok: 1 }
db.vw_unresolved_complaints.find()
{
  communicationId: 101,
  customerId: 1,
  customerName: 'Rahul',
  subject: 'Premium payment issue',
  message: 'Premium amount was deducted twice.',
  status: 'Unresolved',
  communicationDate: ISODate('2026-12-25T06:57:06.891Z')
}
{
  communicationId: 103,
  customerId: 3,
  customerName: 'Amit',
  subject: 'Claim delay',
  message: 'My insurance claim is still pending.',
  status: 'Unresolved',
  communicationDate: ISODate('2026-12-25T06:57:06.891Z')
}
db.getCollectionInfos({
    name: "vw_unresolved_complaints"
})
[
  {
    name: 'vw_unresolved_complaints',
    type: 'view',
    options: {
      viewOn: 'customer_communications',
      pipeline: [
        { '$match': { communicationType: 'Complaint', status: 'Unresolved' } },
        {
          '$project': {
            _id: 0,
            communicationId: 1,
            customerId: 1,
            customerName: 1,
            subject: 1,
            message: 1,
            status: 1,
            communicationDate: 1
          }
        }
      ]
    },
    info: { readOnly: true }
  }
]
rs0 [direct: primary] InsuranceDB


