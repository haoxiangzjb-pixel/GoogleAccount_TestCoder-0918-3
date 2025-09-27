// Rust 所有权演示

fn main() {
    // 1. 所有权转移 (Move)
    println!("--- 所有权转移 ---");
    let s1 = String::from("hello");
    let s2 = s1; // s1 的所有权转移给 s2，s1 不再有效

    // println!("{}", s1); // 这行会报错，因为 s1 已被移动
    println!("s2 = {}", s2);

    // 2. 克隆 (Clone)
    println!("\n--- 克隆 ---");
    let s3 = String::from("world");
    let s4 = s3.clone(); // 创建 s3 的深拷贝，s3 和 s4 各自拥有独立的数据

    println!("s3 = {}, s4 = {}", s3, s4);

    // 3. 函数参数的所有权
    println!("\n--- 函数参数的所有权 ---");
    let s5 = String::from("Rust");
    takes_ownership(s5); // s5 的所有权被转移到函数内部
    // println!("{}", s5); // 这行会报错，因为 s5 已被移动

    let x = 5;
    makes_copy(x); // i32 实现了 Copy trait，所以这里发生了拷贝，而不是移动
    println!("x is still accessible: {}", x); // x 仍然可以访问

    // 4. 函数返回值的所有权
    println!("\n--- 函数返回值的所有权 ---");
    let s6 = gives_ownership(); // 函数返回值的所有权被移动给 s6
    println!("s6 = {}", s6);

    let s7 = String::from("demo");
    let s8 = takes_and_gives_back(s7); // s7 被移动到函数中，函数返回值的所有权移动给 s8
    // println!("{}", s7); // 这行会报错，因为 s7 已被移动
    println!("s8 = {}", s8);
}

// 这个函数获取 String 的所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string 离开作用域，其内存被释放 (drop)
}

// 这个函数接收一个 Copy 类型的值，原值仍然有效
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer 离开作用域，但因为是 Copy 类型，所以不做任何特殊操作
}

// 这个函数返回一个 String，所有权被转移给调用者
fn gives_ownership() -> String {
    let some_string = String::from("from function");
    some_string // some_string 的所有权被返回
}

// 这个函数接收一个 String 并返回一个 String
fn takes_and_gives_back(a_string: String) -> String {
    a_string // a_string 的所有权被返回
}