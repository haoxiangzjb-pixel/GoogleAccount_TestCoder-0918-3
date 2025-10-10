fn main() {
    // --- 基本类型 (Copy 类型) ---
    let x = 5;
    let y = x; // x 的值被复制给 y，x 依然有效
    println!("x = {}, y = {}", x, y); // 这行代码可以正常运行

    // --- String 类型 (非 Copy 类型) ---
    let s1 = String::from("hello");
    let s2 = s1; // s1 的所有权被移动到 s2，s1 不再有效

    // println!("{}", s1); // 这行代码会报错，因为 s1 已经被移动

    // --- 函数传参 ---
    let s3 = String::from("world");
    take_ownership(s3); // s3 的所有权被移动到函数内部

    // println!("{}", s3); // 这行代码会报错，因为 s3 的所有权已被移动

    let x2 = 5;
    make_copy(x2); // x2 是 Copy 类型，值被复制，x2 依然有效
    println!("x2 is still valid: {}", x2); // 这行代码可以正常运行

    // --- 函数返回值 ---
    let s4 = gives_ownership(); // 函数返回值的所有权被移动到 s4
    println!("s4 received ownership: {}", s4);

    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5); // s5 的所有权被移动到函数，然后返回值的所有权移动到 s6
    // s5 在这里已经无效
    println!("s6 received ownership: {}", s6);
}

fn take_ownership(some_string: String) {
    println!("This string is now mine: {}", some_string);
    // some_string 在此作用域结束时被丢弃
}

fn make_copy(some_integer: i32) {
    println!("This integer was copied: {}", some_integer);
    // some_integer 是 Copy 类型，在此作用域结束时不会被丢弃，而是被简单地移出栈
}

fn gives_ownership() -> String {
    let some_string = String::from("yours");
    some_string // some_string 的所有权被移动到调用方
}

fn takes_and_gives_back(a_string: String) -> String {
    a_string // a_string 的所有权被移动到调用方
}