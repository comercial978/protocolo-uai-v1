// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

contract UAIStaking is ReentrancyGuard {
    IERC20 public stakingToken;

    // Controla o saldo e o momento exato que o usuário depositou
    mapping(address => uint256) public balances;
    mapping(address => uint256) public lastStakeTime;

    // Taxa de recompensa do MVP
    uint256 public constant REWARD_RATE = 100;

    event Staked(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);
    event RewardPaid(address indexed user, uint256 reward);

    constructor(address _stakingToken) {
        stakingToken = IERC20(_stakingToken);
    }

    /**
     * @dev Função para depositar tokens no contrato.
     * O modificador 'nonReentrant' é a proteção exigida na Etapa 3.
     */
    function stake(uint256 amount) external nonReentrant {
        require(amount > 0, "O valor deve ser maior que zero");

        // Transfere os tokens da carteira do usuário para este contrato
        stakingToken.transferFrom(msg.sender, address(this), amount);

        // Atualiza o saldo e o tempo de início
        balances[msg.sender] += amount;
        lastStakeTime[msg.sender] = block.timestamp;

        emit Staked(msg.sender, amount);
    }

    /**
     * @dev Função para sacar os tokens depositados e as recompensas geradas.
     * Protegida contra reentrancy attacks.
     */
    function withdraw() external nonReentrant {
        uint256 stakedAmount = balances[msg.sender];
        require(stakedAmount > 0, "Nenhum saldo em staking");

        // Calcula o tempo que o dinheiro ficou preso (timestamp atual - timestamp do depósito)
        uint256 timeStaked = block.timestamp - lastStakeTime[msg.sender];
        
        // Cálculo simples de recompensa para o MVP
        uint256 reward = (stakedAmount * timeStaked * REWARD_RATE) / 100000;

        // Zera o saldo ANTES de transferir o dinheiro (padrão Checks-Effects-Interactions)
        balances[msg.sender] = 0;

        // Devolve o valor original + recompensa
        stakingToken.transfer(msg.sender, stakedAmount + reward);

        emit Withdrawn(msg.sender, stakedAmount);
        emit RewardPaid(msg.sender, reward);
    }
}