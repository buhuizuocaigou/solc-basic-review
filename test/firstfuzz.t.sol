//SPDX-License-Identifier:MIT
pragma solidity ^0.8.20;

import {Contract} from "../src/Counter.sol";
import {Test} from "../lib/forge-std/src/Test.sol"; //加test测试 函数后续加作弊码用
import {StdInvariant} from "../lib/forge-std/src/StdInvariant.sol"; //状态性测试叠加测试的必备的模块条件

contract testFuzz_fuzz1 is Test {
    Contract fuzzcontract; //实例化是大哥给二哥传承 学名状态声明 为啥要写这个状态生命
    //合约内声明了一个名为fuzzcontract的状态变量  他的类型是 Contract  也就是 之前我们import 引入注册时
    //这个东西并没有进行复制 所以只是一个证明 告诉你 大哥给二哥的传承
    function setUp() public {
        //函数不是被继承的对象
        fuzzcontract = new Contract(); //实例化是 告诉你 我在大哥的剧本上又复制出来了一个复制品。并且在我这个合约内一个名字
        //并且是部署到脸上  部署后的地址付给了fuzzcontract
        targetContract(address(fuzzcontract));
    }
    function testFuzz_fuzz2(uint256 data) public {
        fuzzcontract.Subdiff(data);
        assertEq(fuzzcontract.ceshizero(), 0); //这里是函数不是 变量
    }
    function invariant_alwaysreturnsZero() public {
        assert(fuzzcontract.ceshizero() == 0);
    }
}
