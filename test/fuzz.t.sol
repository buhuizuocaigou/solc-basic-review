// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {MyCounter} from "../src/Counter.sol";
import {Test} from "forge-std/Test.sol";
contract Fuzztest is Test {
    MyCounter fuzztest1;

    function setUp() public {
        fuzztest1 = new MyCounter();
    }
    function test_fuzz_first(uint256 data) public {
        // uint256 data = 0;
        fuzztest1.doStuff(data);
        assert(fuzztest1.alwayzero() == 0);
    }
}
