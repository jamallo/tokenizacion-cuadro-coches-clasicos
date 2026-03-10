// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";

contract CuadroNFT is ERC721 {

    uint256 public nextTokenId;

    constructor() ERC721("CuadroCochesClasicos", "CCC-NFT") {}

    function mint(address to) public {
        nextTokenId++;
        _mint(to, nextTokenId);
    }
}