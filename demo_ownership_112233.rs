fn main() {
    // --- 基本所有权转移 ---
    println!("--- 基本所有权转移 ---");
    let s1 = String::from("hello"); // s1 拥有字符串 "hello"
    let s2 = s1; // 所有权从 s1 转移到 s2
    // println!("{}", s1); // 错误！s1 不再有效，此行会编译失败
    println!("s2 = {}", s2); // 正确，s2 现在拥有这个字符串

    // --- 函数所有权转移 ---
    println!("\n--- 函数所有权转移 ---");
    let s3 = String::from("world");
    takes_ownership(s3); // s3 的所有权被移动到函数内部
    // println!("{}", s3); // 错误！s3 在这里不再有效

    let x = 5; // i32 是 Copy 类型，行为不同
    makes_copy(x); // x 的值被复制到函数内部
    println!("x is still usable after makes_copy: {}", x); // 正确，x 仍然有效
}

// 该函数获取一个 String 的所有权
fn takes_ownership(some_string: String) {
    println!("Function took ownership of: {}", some_string);
    // some_string 在这里离开作用域，其值被丢弃 (dropped)
}

// 该函数获取一个 i32 的值，i32 是 Copy 类型，所以它会被复制
fn makes_copy(some_integer: i32) {
    println!("Function copied the integer: {}", some_integer);
    // some_integer 在这里离开作用域，但因为是 Copy 类型，所以没有影响
}