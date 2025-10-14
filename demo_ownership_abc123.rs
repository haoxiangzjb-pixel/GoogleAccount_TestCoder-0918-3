fn main() {
    // 基本所有权转移示例
    println!("--- Ownership Transfer Demo ---");
    let s1 = String::from("hello");
    let s2 = s1; // s1 的所有权被移动到 s2，s1 不再有效

    // println!("{}", s1); // 这行如果取消注释会报错，因为 s1 已被移动
    println!("s2 is {}", s2);

    // 函数所有权示例
    println!("\n--- Function Ownership Demo ---");
    let s3 = String::from("world");
    takes_ownership(s3); // s3 的所有权被移动到函数内部
    // println!("{}", s3); // 这行如果取消注释会报错

    let x = 5; // i32 是 Copy 类型，不会转移所有权
    makes_copy(x); // 实际上是 x 的副本被传递
    println!("x is still usable after function call: {}", x); // x 仍然可用

    // 返回值所有权示例
    println!("\n--- Return Ownership Demo ---");
    let s4 = gives_ownership(); // 函数返回一个值，所有权转移给 s4
    let s5 = String::from("rust");
    let s6 = takes_and_gives_back(s5); // s5 的所有权被移入函数，然后返回值的所有权转移给 s6
    // println!("{}", s5); // 这行如果取消注释会报错
    println!("s4: {}, s6: {}", s4, s6);
}

fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string 在这里离开作用域，其内存被释放
}

fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer 在这里离开作用域，但因为是 Copy 类型，所以不会有所有权问题
}

fn gives_ownership() -> String {
    let some_string = String::from("yours");
    some_string // 将 some_string 的所有权移出函数
}

fn takes_and_gives_back(a_string: String) -> String {
    a_string // 接收所有权，然后将其返回
}