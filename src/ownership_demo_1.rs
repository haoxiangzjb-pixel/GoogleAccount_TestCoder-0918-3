// Rust 所有权演示

fn main() {
    // 1. 变量绑定和所有权的获取
    let s1 = String::from("hello"); // s1 绑定到字符串，拥有其所有权
    println!("s1: {}", s1);

    // 2. 移动语义 (Move Semantics)
    let s2 = s1; // 所有权从 s1 移动到 s2，s1 不再有效
    // println!("s1: {}", s1); // 取消注释会导致编译错误，因为 s1 已被移动
    println!("s2: {}", s2);

    // 3. 克隆 (Clone) - 深拷贝
    let s3 = s2.clone(); // 创建 s2 的一个完整副本，s3 获得新副本的所有权
    println!("s2: {}", s2); // s2 仍然有效，因为 clone() 创建了新的数据
    println!("s3: {}", s3); // s3 是一个独立的、拥有所有权的变量

    // 4. 函数传参和所有权
    let s4 = String::from("world");
    takes_ownership(s4); // s4 的所有权被移动到函数内部
    // println!("{}", s4); // 取消注释会导致编译错误，因为 s4 已被移动

    // 5. 返回值和所有权
    let s5 = gives_ownership(); // 函数返回一个值，所有权被移动给 s5
    println!("s5: {}", s5);

    let s6 = String::from("rust");
    let (s7, len) = calculate_length(s6); // 函数可以返回元组，转移所有权
    println!("The length of '{}' is {}.", s7, len);
}

// 该函数获取一个 String 的所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // 函数结束时，some_string 离开作用域，其值被丢弃 (dropped)
}

// 该函数创建一个 String 并将其所有权返回
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // some_string 的所有权被移动到调用者
}

// 该函数接收一个 String，计算其长度，并将所有权和长度一起返回
fn calculate_length(s: String) -> (String, usize) {
    let length = s.len(); // len() 返回字符串的长度
    (s, length) // 返回元组，将所有权移回给调用者
}