namespace java com.example.product
namespace py product

struct Product {
  1: required string id,
  2: required string name,
  3: optional string description,
  4: required double price,
  5: optional i32 stockQuantity,
  6: optional string category,
  7: optional list<string> tags,
  8: optional bool isAvailable,
  9: optional i64 createdAt,
  10: optional i64 updatedAt
}
