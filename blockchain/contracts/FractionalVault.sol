// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./CuadroToken.sol";
import "@openzeppelin/contracts/token/ERC721/IERC721.sol";

contract FractionalVault {

    IERC721 public nft;
    uint256 public nftId;

    CuadroToken public token;

    constructor(address nftAddress, uint256 _nftId) {

        nft = IERC721(nftAddress);
        nftId = _nftId;

        token = new CuadroToken(msg.sender);
    }

    function depositNFT() public {

        nft.transferFrom(msg.sender, address(this), nftId);

    }
}