// Exemplo de uso do match em Rust para lidar com diferentes valores de enum

// Definindo um enum para representar diferentes tipos de mensagem
#[derive(Debug)]
enum Message {
    Quit,
    Move { x: i32, y: i32 },
    Write(String),
    ChangeColor(i32, i32, i32),
}

// Definindo um enum para representar diferentes estados
#[derive(Debug)]
enum Status {
    Conectado,
    Desconectado,
    EmEspera,
}

// Função que usa match para lidar com diferentes valores de enum
fn process_message(msg: Message) {
    match msg {
        Message::Quit => {
            println!("Recebida mensagem para sair do programa.");
        },
        Message::Move { x, y } => {
            println!("Movendo para posição x: {}, y: {}", x, y);
        },
        Message::Write(text) => {
            println!("Escrevendo texto: '{}'", text);
        },
        Message::ChangeColor(r, g, b) => {
            println!("Mudando cor para RGB({}, {}, {})", r, g, b);
        },
    }
}

// Função que retorna uma string com base no status
fn status_to_string(status: Status) -> String {
    match status {
        Status::Conectado => "O sistema está conectado".to_string(),
        Status::Desconectado => "O sistema está desconectado".to_string(),
        Status::EmEspera => "O sistema está em espera".to_string(),
    }
}

// Função que demonstra match com Option<T>
fn divide(x: f64, y: f64) -> Option<f64> {
    if y == 0.0 {
        None
    } else {
        Some(x / y)
    }
}

fn main() {
    // Exemplo com o enum Message
    let msg1 = Message::Write(String::from("Olá, Rust!"));
    let msg2 = Message::Move { x: 10, y: 20 };
    let msg3 = Message::ChangeColor(255, 0, 0);
    let msg4 = Message::Quit;

    println!("Processando mensagens:");
    process_message(msg1);
    process_message(msg2);
    process_message(msg3);
    process_message(msg4);

    println!("\n---");

    // Exemplo com o enum Status
    let status1 = Status::Conectado;
    let status2 = Status::EmEspera;

    println!("Status: {}", status_to_string(status1));
    println!("Status: {}", status_to_string(status2));

    println!("\n---");

    // Exemplo com Option<T> e match
    let resultado1 = divide(10.0, 2.0);
    let resultado2 = divide(10.0, 0.0);

    match resultado1 {
        Some(valor) => println!("10 / 2 = {}", valor),
        None => println!("Divisão por zero!"),
    }

    match resultado2 {
        Some(valor) => println!("10 / 0 = {}", valor),
        None => println!("Divisão por zero!"),
    }

    println!("\n---");

    // Exemplo com match em valores primitivos
    let numero = 3;

    match numero {
        1 => println!("Um"),
        2 => println!("Dois"),
        3 => println!("Três"),
        4 => println!("Quatro"),
        _ => println!("Outro número"),  // O _ é um "catch-all" para qualquer outro valor
    }
}