// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

contract MyCounter {
    uint256 public alwayzero = 0;
    uint256 private hiddenzero = 0;

    function doStuff(uint256 data) public {
        if (data == 6) {
            alwayzero = 1;
        }
        if (hiddenzero == 8) {
            alwayzero = 1;
        }
        hiddenzero = data;
    }
}
