db.temperatures.aggregate([
  {
    $project: {
      city: 1,
      state: 1,
      date: 1,
      maxTemp: "$temp.max_c",
      minTemp: "$temp.min_c"
    }
  },
  {
    $facet: {
      hottestDays: [
        { $sort: { maxTemp: -1 } },
        { $limit: 5 }
      ],
      coldestDays: [
        { $sort: { minTemp: 1 } },
        { $limit: 5 }
      ]
    }
  }
])
