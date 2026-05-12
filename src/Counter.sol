//SPDX-License-Identifier:MIT
pragma solidity ^0.8.20;

contract Contract {
    uint256 public ceshizero = 0;
    uint256 public hiddenzero = 0;
    function Subdiff(uint256 data) public {
        if (data == 7) {
            ceshizero = 1;
        }
        if (hiddenzero == 20) {
            ceshizero = 1;
        }
        hiddenzero = data; //为了继承上次留下的接着上次的继续下去
    }
}
