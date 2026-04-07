// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract UAIClientNFT is ERC721, Ownable {
    uint256 private _nextTokenId;

    constructor() ERC721("UAI Digital Solution", "UAISOL") Ownable(msg.sender) {}

    function mintSolution(address to) public onlyOwner {
        uint256 tokenId = _nextTokenId++;
        _safeMint(to, tokenId);
    }
}