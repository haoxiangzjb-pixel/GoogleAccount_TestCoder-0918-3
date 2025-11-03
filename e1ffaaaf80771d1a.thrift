// Definição do serviço Thrift com métodos de RPC
namespace java com.example.service
namespace cpp example.service
namespace py example_service

// Definição de tipos
struct User {
  1: i32 id,
  2: string name,
  3: string email,
  4: bool active = true
}

struct Request {
  1: string operation,
  2: map<string, string> params
}

struct Response {
  1: bool success,
  2: string message,
  3: string data
}

exception ServiceException {
  1: string message,
  2: i32 code
}

// Definição do serviço
service ExampleService {
  // Métodos básicos
  string ping(),
  string echo(1: string message),
  
  // Métodos com tipos complexos
  User getUser(1: i32 userId) throws (1: ServiceException ex),
  list<User> getAllUsers(),
  
  // Métodos de manipulação
  bool createUser(1: User user) throws (1: ServiceException ex),
  bool updateUser(1: User user) throws (1: ServiceException ex),
  bool deleteUser(1: i32 userId) throws (1: ServiceException ex),
  
  // Método genérico de processamento
  Response processRequest(1: Request request) throws (1: ServiceException ex)
}