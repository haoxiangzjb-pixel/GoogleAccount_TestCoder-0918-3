namespace py servico_rpc
namespace java com.example.rpc

/**
 * Estruturas de dados
 */
struct Usuario {
  1: i64 id,
  2: string nome,
  3: string email,
  4: bool ativo = true
}

struct Produto {
  1: i64 id,
  2: string nome,
  3: double preco,
  4: i32 estoque
}

struct Pedido {
  1: i64 id,
  2: i64 usuario_id,
  3: list<Produto> itens,
  4: double total,
  5: string status
}

/**
 * Exceções personalizadas
 */
exception NaoEncontradoException {
  1: string mensagem
}

exception ValidacaoException {
  1: string campo,
  2: string erro
}

exception ServicoIndisponivelException {
  1: string codigo,
  2: string detalhes
}

/**
 * Serviço de gerenciamento de usuários
 */
service ServicoUsuarios {
  /**
   * Obtém um usuário pelo ID
   */
  Usuario obterUsuario(1: i64 id) throws (1: NaoEncontradoException nao_encontrado),

  /**
   * Lista todos os usuários
   */
  list<Usuario> listarUsuarios(),

  /**
   * Cria um novo usuário e retorna o ID gerado
   */
  i64 criarUsuario(1: Usuario usuario) throws (1: ValidacaoException validacao),

  /**
   * Atualiza um usuário existente
   */
  bool atualizarUsuario(1: i64 id, 2: Usuario usuario) throws (1: NaoEncontradoException nao_encontrado, 2: ValidacaoException validacao),

  /**
   * Remove um usuário pelo ID
   */
  bool deletarUsuario(1: i64 id) throws (1: NaoEncontradoException nao_encontrado),

  /**
   * Busca usuários por nome (busca parcial)
   */
  list<Usuario> buscarPorNome(1: string nome)
}

/**
 * Serviço de gerenciamento de produtos
 */
service ServicoProdutos {
  /**
   * Obtém um produto pelo ID
   */
  Produto obterProduto(1: i64 id) throws (1: NaoEncontradoException nao_encontrado),

  /**
   * Lista todos os produtos
   */
  list<Produto> listarProdutos(),

  /**
   * Cria um novo produto
   */
  i64 criarProduto(1: Produto produto) throws (1: ValidacaoException validacao),

  /**
   * Atualiza o estoque de um produto
   */
  bool atualizarEstoque(1: i64 id, 2: i32 quantidade) throws (1: NaoEncontradoException nao_encontrado),

  /**
   * Busca produtos por faixa de preço
   */
  list<Produto> buscarPorFaixaPreco(1: double preco_min, 2: double preco_max)
}

/**
 * Serviço de gerenciamento de pedidos
 */
service ServicoPedidos {
  /**
   * Cria um novo pedido
   */
  i64 criarPedido(1: i64 usuario_id, 2: list<i64> produto_ids) throws (1: NaoEncontradoException nao_encontrado, 2: ValidacaoException validacao),

  /**
   * Obtém um pedido pelo ID
   */
  Pedido obterPedido(1: i64 id) throws (1: NaoEncontradoException nao_encontrado),

  /**
   * Lista pedidos de um usuário
   */
  list<Pedido> listarPedidosPorUsuario(1: i64 usuario_id),

  /**
   * Atualiza o status de um pedido
   */
  bool atualizarStatus(1: i64 id, 2: string status) throws (1: NaoEncontradoException nao_encontrado, 2: ValidacaoException validacao),

  /**
   * Cancela um pedido pendente
   */
  bool cancelarPedido(1: i64 id) throws (1: NaoEncontradoException nao_encontrado, 2: ServicoIndisponivelException indisponivel)
}
