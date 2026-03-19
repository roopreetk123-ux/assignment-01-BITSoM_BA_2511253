// ===============================
// MongoDB Queries
// ===============================

// Q1: Find all orders placed by customers from Mumbai
db.orders.find(
  { "customer.city": "Mumbai" }
);

--------------------------------------------------

// Q2: Calculate total order value for each order
db.orders.aggregate([
  {
    $addFields: {
      total_value: {
        $sum: {
          $map: {
            input: "$items",
            as: "item",
            in: { $multiply: ["$$item.unit_price", "$$item.quantity"] }
          }
        }
      }
    }
  }
]);

--------------------------------------------------

// Q3: Find top 3 products by total quantity sold
db.orders.aggregate([
  { $unwind: "$items" },
  {
    $group: {
      _id: "$items.product_name",
      total_quantity: { $sum: "$items.quantity" }
    }
  },
  { $sort: { total_quantity: -1 } },
  { $limit: 3 }
]);

--------------------------------------------------

// Q4: Count number of orders handled by each sales representative
db.orders.aggregate([
  {
    $group: {
      _id: "$sales_rep.name",
      total_orders: { $sum: 1 }
    }
  }
]);

--------------------------------------------------

// Q5: Find all orders where total value is greater than 10,000
db.orders.aggregate([
  {
    $addFields: {
      total_value: {
        $sum: {
          $map: {
            input: "$items",
            as: "item",
            in: { $multiply: ["$$item.unit_price", "$$item.quantity"] }
          }
        }
      }
    }
  },
  {
    $match: {
      total_value: { $gt: 10000 }
    }
  }
]);