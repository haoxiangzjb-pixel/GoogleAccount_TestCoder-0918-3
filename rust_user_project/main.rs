use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Необходимо добавить serde и rand в зависимости Cargo.toml для полноценной работы.
// Так как Cargo отсутствует, я включу определение структуры и логику сохранения вручную.
// Для простоты, сериализация будет в текстовом виде, а не в бинарном или JSON.

#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

impl User {
    fn new(name: String, age: u32) -> Self {
        User { name, age }
    }

    fn save_to_random_file(&self) -> std::io::Result<String> {
        // Генерация случайного (по сути, уникального) имени файла на основе времени в наносекундах
        let start = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .map_err(|e| std::io::Error::new(std::io::ErrorKind::Other, e))?;
        let rand_string = start.as_nanos();
        let filename = format!("user_data_{}.txt", rand_string);

        let mut file = File::create(&filename)?;
        writeln!(file, "Name: {}", self.name)?;
        writeln!(file, "Age: {}", self.age)?;
        
        println!("User data saved to file: {}", filename);
        Ok(filename)
    }
}

fn main() {
    let user = User::new("Alice".to_string(), 30);
    match user.save_to_random_file() {
        Ok(filename) => {
            println!("Successfully saved user to '{}'.", filename);
        }
        Err(e) => {
            eprintln!("Failed to save user: {}", e);
        }
    }
}