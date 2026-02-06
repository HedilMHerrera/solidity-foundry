// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/HelloWorld.sol";

contract HelloWorldTest is Test {
    HelloWorld hello;

    function setUp() public {
        hello = new HelloWorld();
    }

    function testInitialMessage() public view {
        string memory message = hello.getMessage();
        assertEq(message, "Hello World");
    }

    function testSetMessage() public {
        hello.setMessage("Hola Foundry");
        assertEq(hello.getMessage(), "Hola Foundry");
    }
}
