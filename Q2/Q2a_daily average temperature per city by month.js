db.temperatures.aggregate([
  {
    $group: {
      _id: {
        city: "$city",
        date: "$date",   // keeps daily granularity
        month: { $substr: ["$date", 0, 7] } // e.g., "2025-01"
      },
      dailyAvg: { $avg: "$temp.avg_c" }
    }
  },
  { $sort: { "_id.city": 1, "_id.date": 1 } }
])
