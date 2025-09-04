db.temperatures.aggregate([
  {
    $lookup: {
      from: "weather",   // collection to join
      let: { city: "$city", date: "$date" },  // variables from temperatures
      pipeline: [
        {
          $match: {
            $expr: { 
              $and: [
                { $eq: ["$city", "$$city"] },   // match same city
                { $eq: ["$date", "$$date"] }    // match same date
              ]
            }
          }
        }
      ],
      as: "weatherData"   // joined results stored in this array
    }
  },
  { $unwind: "$weatherData" },  // flatten the array (1 weather record per row)
  {
    $project: {
      city: 1,
      date: 1,
      avgTemp: "$temp.avg_c",
      condition: "$weatherData.condition",
      isRaining: { $cond: [{ $eq: ["$weatherData.condition", "Rain"] }, true, false] }
    }
  }
])
