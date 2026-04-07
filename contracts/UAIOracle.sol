// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Importa a interface oficial da Chainlink para buscar preços do mundo real
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

interface AggregatorV3Interface {
  function latestRoundData()
    external
    view
    returns (
      uint80 roundId,
      int256 answer,
      uint256 startedAt,
      uint256 updatedAt,
      uint80 answeredInRound
    );
}

contract UAIOracle {
    AggregatorV3Interface internal dataFeed;

    /**
     * Rede: Sepolia (Ethereum Testnet)
     * Par: ETH / USD
     * Endereço do Feed: 0x694AA1769357215DE4FAC081bf1f309aDC325306
     */
    constructor() {
        dataFeed = AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306);
    }

    /**
     * Retorna o preço atual do ETH em Dólares
     */
    function obterPrecoETH() public view returns (int256) {
        (
            /* uint80 roundID */,
            int256 price,
            /*uint startedAt*/,
            /*uint timeStamp*/,
            /*uint80 answeredInRound*/
        ) = dataFeed.latestRoundData();
        return price;
    }
}