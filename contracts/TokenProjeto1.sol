// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Importa as bibliotecas padrão de segurança
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";

contract TokenProjeto1 is ERC20, Ownable, ERC20Burnable {
    
    // Define o nome "Token de Ativo Real" e o símbolo "TAR"
    // O Ownable(msg.sender) define que quem publicar o contrato é o dono
    constructor() ERC20("Token de Ativo Real", "TAR") Ownable(msg.sender) {}

    // Função para criar tokens (apenas o dono pode chamar)
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}