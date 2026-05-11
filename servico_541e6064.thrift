namespace py servico
namespace java com.example.servico

struct Usuario {
  1: i32 id,
  2: string nome,
  3: string email,
  4: bool ativo
}

struct Produto {
  1: i32 id,
  2: string nome,
  3: double preco,
  4: i32 estoque
}

exception NaoEncontradoException {
  1: string mensagem
}

exception ValidacaoException {
  1: string mensagem
}

service ServicoUsuarios {
  Usuario obterUsuario(1: i32 id) throws (1: NaoEncontradoException nao_encontrado),
  list<Usuario> listarUsuarios(),
  i32 criarUsuario(1: Usuario usuario) throws (1: ValidacaoException validacao),
  bool atualizarUsuario(1: i32 id, 2: Usuario usuario) throws (1: NaoEncontradoException nao_encontrado),
  bool deletarUsuario(1: i32 id) throws (1: NaoEncontradoException nao_encontrado)
}

service ServicoProdutos {
  Produto obterProduto(1: i32 id) throws (1: NaoEncontradoException nao_encontrado),
  list<Produto> listarProdutos(),
  i32 criarProduto(1: Produto produto) throws (1: ValidacaoException validacao),
  bool atualizarEstoque(1: i32 id, 2: i32 quantidade) throws (1: NaoEncontradoException nao_encontrado),
  list<Produto> buscarPorFaixaPreco(1: double preco_min, 2: double preco_max)
}
