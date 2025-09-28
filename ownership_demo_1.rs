// Rust 所有权示例代码

fn main() {
    // 1. 变量绑定到值时获得所有权
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // 2. 移动语义 (Move) - s1 的所有权转移给 s2
    let s2 = s1; // 此时 s1 不再有效，被移动了
    // println!("s1 after move: {}", s1); // 这一行会报错，因为 s1 不再拥有数据
    println!("s2: {}", s2);

    // 3. 克隆 (Clone) - 创建一个全新的、独立的副本
    let s3 = s2.clone();
    println!("s2: {}, s3: {}", s2, s3);

    // 4. 函数所有权传递
    let s4 = String::from("world");
    takes_ownership(s4); // s4 的所有权被移动到函数内部
    // println!("{}", s4); // 这一行会报错，因为 s4 已经被移动

    // 5. 借用 (Borrowing)
    let s5 = String::from("Rust");
    let len = calculate_length(&s5); // 传递 s5 的引用，不转移所有权
    println!("The length of '{}' is {}.", s5, len); // s5 仍然有效

    // 6. 可变借用 (Mutable Borrowing)
    let mut s6 = String::from("Hello");
    println!("Before change: {}", s6);
    change_string(&mut s6); // 传递可变引用
    println!("After change: {}", s6);
}

// 这个函数获取 String 的所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string 在这里离开作用域，其值被丢弃 (dropped)
}

// 这个函数接收一个字符串切片的引用，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()
    // s 是一个引用，它不拥有其指向的数据，所以它离开作用域时不会发生任何事情
}

// 这个函数接收一个可变引用，可以修改其指向的数据
fn change_string(s: &mut String) {
    s.push_str(", World!");
    // s 是一个可变引用，它不拥有其指向的数据，所以它离开作用域时不会发生任何事情
}