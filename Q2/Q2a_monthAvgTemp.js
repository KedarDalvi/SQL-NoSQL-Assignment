db.temperatures.aggregate([
  {
    $group: {
      _id: {
        city: "$city",
        month: { $substr: ["$date", 0, 7] }
      },
      monthlyAvg: { $avg: "$temp.avg_c" }
    }
  },
  { $sort: { "_id.city": 1, "_id.month": 1 } }
])
