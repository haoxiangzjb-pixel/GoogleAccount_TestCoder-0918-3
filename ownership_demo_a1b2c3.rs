fn main() {
    // --- 示例 1: 基本所有权转移 ---
    println!("--- 示例 1: 基本所有权转移 ---");
    let s1 = String::from("hello"); // s1 拥有字符串 "hello"
    println!("s1 创建: {}", s1);

    let s2 = s1; // 所有权从 s1 转移到 s2
    // println!("尝试打印 s1: {}", s1); // 这一行会报错，因为 s1 不再有效

    println!("s2 接管了所有权: {}", s2);
    println!("s1 已被移动，无法访问。\n");

    // --- 示例 2: 函数调用中的所有权 ---
    println!("--- 示例 2: 函数调用中的所有权 ---");
    let s3 = String::from("world");
    println!("s3 在 main 中创建: {}", s3);

    take_ownership(s3); // s3 的所有权被移动到函数内部
    // println!("尝试打印 s3: {}", s3); // 这一行会报错

    let x = 5; // i32 是 Copy 类型，不会转移所有权
    println!("x 在 main 中创建: {}", x);
    make_copy(x); // x 的值被复制并传递给函数
    println!("x 在 main 中仍然可用: {}", x); // 这是合法的
    println!("x 的所有权没有被转移。\n");

    // --- 示例 3: 返回值和所有权 ---
    println!("--- 示例 3: 返回值和所有权 ---");
    let s4 = String::from("hello");
    println!("s4 在 main 中创建: {}", s4);

    let (s5, len) = calculate_length(s4); // s4 的所有权转移到函数，然后 s5 获得新所有权
    println!("s5 从函数返回，获得所有权: '{}', 长度为 {}。", s5, len);
    // println!("s4 已被移动: {}", s4); // 这一行会报错
    println!("s4 已被移动，无法访问。\n");
}

// 这个函数获取一个 String 的所有权
fn take_ownership(some_string: String) {
    println!("在函数 take_ownership 中: {}", some_string);
    // some_string 在这里离开作用域，其内存被释放
}

// 这个函数获取一个 Copy 类型的值
fn make_copy(some_integer: i32) {
    println!("在函数 make_copy 中: {}", some_integer);
    // some_integer 在这里离开作用域，但因为是 Copy 类型，所以没有特殊操作
}

// 这个函数获取一个 String 的所有权，计算其长度，然后返回所有权
fn calculate_length(s: String) -> (String, usize) {
    let length = s.len(); // len() 返回字符串的长度
    (s, length) // 返回 String 和其长度
}