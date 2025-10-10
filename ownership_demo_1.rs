// Rust 所有权演示

fn main() {
    // 1. 变量绑定和所有权
    let s1 = String::from("hello"); // s1 拥有这个字符串
    println!("s1: {}", s1);

    // 2. 移动语义 (Move)
    let s2 = s1; // s1 的值被移动到 s2，s1 不再有效
    // println!("s1: {}", s1); // 这一行会报错，因为 s1 已被移动
    println!("s2: {}", s2);

    // 3. 克隆 (Clone)
    let s3 = s2.clone(); // 创建 s2 的深拷贝
    println!("s2: {}, s3: {}", s2, s3); // s2 和 s3 都有效

    // 4. 函数和所有权
    let s4 = String::from("world");
    takes_ownership(s4); // s4 的值被移动到函数内部，s4 不再有效
    // println!("{}", s4); // 这一行会报错

    let x = 5;
    makes_copy(x); // x 是 Copy 类型，会被复制
    println!("x is still valid: {}", x); // x 仍然有效

    // 5. 返回值和所有权
    let s5 = gives_ownership(); // 函数返回一个值，所有权转移给 s5
    let s6 = String::from("hello");
    let s7 = takes_and_gives_back(s6); // s6 被移动进函数，然后所有权返回给 s7
    println!("s5: {}, s7: {}", s5, s7);
}

fn takes_ownership(some_string: String) {
    println!("函数内部接收到的字符串: {}", some_string);
    // some_string 在这里离开作用域并被丢弃
}

fn makes_copy(some_integer: i32) {
    println!("函数内部接收到的整数: {}", some_integer);
    // some_integer 在这里离开作用域，但因为是 Copy 类型，所以只是被复制，没有被移动
}

fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // some_string 的所有权被返回给调用者
}

fn takes_and_gives_back(a_string: String) -> String {
    a_string // a_string 被接收，然后所有权被返回给调用者
}