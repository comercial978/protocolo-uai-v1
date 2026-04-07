// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract UAIGovernance {
    IERC20 public governanceToken;

    struct Proposal {
        string description;
        uint256 voteCount;
        bool executed;
    }

    Proposal[] public proposals;
    mapping(uint256 => mapping(address => bool)) public hasVoted;

    event ProposalCreated(uint256 proposalId, string description);
    event Voted(uint256 proposalId, address voter, uint256 weight);
    event ProposalExecuted(uint256 proposalId);

    constructor(address _governanceToken) {
        governanceToken = IERC20(_governanceToken);
    }

    function createProposal(string memory _description) external {
        proposals.push(Proposal({
            description: _description,
            voteCount: 0,
            executed: false
        }));
        emit ProposalCreated(proposals.length - 1, _description);
    }

    function vote(uint256 _proposalId) external {
        require(_proposalId < proposals.length, "Proposta nao existe");
        require(!hasVoted[_proposalId][msg.sender], "Voce ja votou nesta proposta");
        
        uint256 voterBalance = governanceToken.balanceOf(msg.sender);
        require(voterBalance > 0, "E necessario ter UAI Tokens para votar");

        hasVoted[_proposalId][msg.sender] = true;
        proposals[_proposalId].voteCount += voterBalance;

        emit Voted(_proposalId, msg.sender, voterBalance);
    }

    function executeProposal(uint256 _proposalId) external {
        require(_proposalId < proposals.length, "Proposta nao existe");
        require(!proposals[_proposalId].executed, "Proposta ja executada");
        require(proposals[_proposalId].voteCount >= 10000 * 10 ** 18, "Votos insuficientes para aprovar");

        proposals[_proposalId].executed = true;
        emit ProposalExecuted(_proposalId);
    }
}