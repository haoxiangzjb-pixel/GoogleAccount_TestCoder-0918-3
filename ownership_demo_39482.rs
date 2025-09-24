fn main() {
    // 基本所有权转移示例
    println!("--- Ownership Transfer ---");
    let s1 = String::from("hello");
    let s2 = s1; // s1 的所有权被移动到 s2，s1 不再有效
    // println!("{s1}, world!"); // 这行代码会报错，因为 s1 已被移动
    println!("s2 is: {}", s2);

    // 函数所有权示例
    println!("\n--- Ownership in Functions ---");
    let s3 = String::from("hello");
    takes_ownership(s3); // s3 的所有权被移动到函数内部
    // println!("{}", s3); // 这行代码会报错，因为 s3 已被移动

    let x = 5;
    makes_copy(x); // x 是 Copy 类型，值被复制，x 依然有效
    println!("x is still valid: {}", x);

    // 返回值所有权示例
    println!("\n--- Ownership from Functions ---");
    let s4 = gives_ownership(); // 函数返回的值被移动给 s4
    println!("s4 received ownership: {}", s4);

    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5); // s5 被移动进去，s6 接收返回值
    println!("s6 received ownership: {}", s6);
    // println!("{}", s5); // 这行代码会报错，因为 s5 已被移动
}

fn takes_ownership(some_string: String) { // some_string 在进入作用域时获得所有权
    println!("Took ownership and will print: {}", some_string);
} // some_string 离开作用域，`drop` 被调用，内存被释放

fn makes_copy(some_integer: i32) { // i32 是 Copy 类型，所以不会转移所有权
    println!("Made a copy (or rather, copied the value) of: {}", some_integer);
} // some_integer 离开作用域，但因为是 Copy 类型，所以不会发生任何事

fn gives_ownership() -> String {             // 函数获取所有权
    let some_string = String::from("hello"); // some_string 获得所有权
    some_string                              // 返回 some_string 的所有权给调用者
}

fn takes_and_gives_back(a_string: String) -> String { // 获取 a_string 的所有权
    a_string  // 返回所有权
}