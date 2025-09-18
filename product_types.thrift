// Product Struct Definition

struct Product {
  1: required i32 id,
  2: required string name,
  3: optional string description,
  4: required double price,
  5: optional i32 quantity_available,
  6: optional string category,
  7: optional bool is_active = true,
  8: optional list<string> tags,
  9: optional map<string, string> attributes,
  10: optional i64 created_at
}