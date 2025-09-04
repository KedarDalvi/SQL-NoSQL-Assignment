db.temperatures.aggregate([
  {
    $group: {
      _id: "$city",
      overallAvg: { $avg: "$temp.avg_c" }
    }
  },
  {
    $facet: {
      hottest: [
        { $sort: { overallAvg: -1 } },
        { $limit: 1 }
      ],
      coldest: [
        { $sort: { overallAvg: 1 } },
        { $limit: 1 }
      ]
    }
  }
])
