// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Inicializador {
    string public nome;
    uint256 public valor;
    address public proprietario;
    bool public ativo;

    // Construtor para inicializar as variáveis
    constructor(string memory _nome, uint256 _valor, bool _ativo) {
        nome = _nome;
        valor = _valor;
        proprietario = msg.sender;
        ativo = _ativo;
    }

    // Função para atualizar o valor (apenas o proprietário)
    function atualizarValor(uint256 _novoValor) external {
        require(msg.sender == proprietario, "Apenas o proprietario pode atualizar");
        valor = _novoValor;
    }

    // Função para alterar o status ativo (apenas o proprietário)
    function alterarStatus(bool _novoStatus) external {
        require(msg.sender == proprietario, "Apenas o proprietario pode alterar");
        ativo = _novoStatus;
    }
}
