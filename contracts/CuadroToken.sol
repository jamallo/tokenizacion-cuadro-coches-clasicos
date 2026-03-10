// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract CuadroToken is ERC20 {

    constructor(address owner) ERC20("Cuadro Participaciones", "CCP") {
        _mint(owner, 1000);
    }

    function decimals() public pure override returns (uint8) {
        return 0;
    }
}