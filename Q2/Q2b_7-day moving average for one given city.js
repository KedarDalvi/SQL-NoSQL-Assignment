db.temperatures.aggregate([
  { $match: { city: "Mumbai" } },   // pick one city
  { $sort: { date: 1 } },           // sort chronologically
  {
    $setWindowFields: {
      partitionBy: "$city",
      sortBy: { date: 1 },
      output: {
        movingAvg7Day: {
          $avg: "$temp.avg_c",
          window: { documents: [-6, 0] } // rolling window: last 6 + current = 7 days
        }
      }
    }
  },
  {
    $project: {
      city: 1,
      date: 1,
      avgTemp: "$temp.avg_c",
      movingAvg7Day: 1
    }
  }
])
