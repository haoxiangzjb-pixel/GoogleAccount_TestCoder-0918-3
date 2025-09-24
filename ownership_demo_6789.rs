// Rust 所有权演示

fn main() {
    // 1. 变量绑定到值时获得所有权
    let s1 = String::from("hello");

    // 2. 移动语义：所有权转移
    let s2 = s1; // s1 的所有权移动到 s2，s1 不再有效

    // println!("{}", s1); // 这行会报错，因为 s1 不再拥有数据

    println!("s2 = {}", s2); // 正确，s2 拥有数据

    // 3. 函数调用中的所有权转移
    let s3 = String::from("world");
    takes_ownership(s3); // s3 的所有权转移到函数内部

    // println!("{}", s3); // 这行会报错，因为 s3 的所有权已转移

    // 4. 值类型的复制（Copy trait）
    let x = 5;
    let y = x; // i32 实现了 Copy trait，这里发生了复制，x 仍然有效

    println!("x = {}, y = {}", x, y); // 都能正确打印

    // 5. 引用和借用
    let s4 = String::from("hello");
    let len = calculate_length(&s4); // 传递引用，不转移所有权
    println!("The length of '{}' is {}.", s4, len); // s4 仍然有效
}

// 这个函数获取 String 的所有权
fn takes_ownership(some_string: String) {
    println!("Taking ownership: {}", some_string);
} // some_string 在这里离开作用域并被丢弃

// 这个函数获取 String 的引用（借用）
fn calculate_length(s: &String) -> usize {
    s.len()
} // 引用 s 离开作用域，但不丢弃它所指向的值