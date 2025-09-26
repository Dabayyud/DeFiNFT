//SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Test, console} from "lib/forge-std/src/Test.sol";
import {BNeFT} from "../src/BNeFT.sol";
import {Vm} from "lib/forge-std/src/Vm.sol";
import {StdCheats} from "lib/forge-std/src/StdCheats.sol";
import {BNeFTScript} from "../script/BNeFT.s.sol";

contract TestBNeFT is Test {
    BNeFTScript public script;
    BNeFT public bNeFT;
    address public USER_1 = makeAddr("user1");

    function setUp() public {
        script = new BNeFTScript();
        bNeFT = script.run();
    }

    function testGetters() public {
        string memory expectedURI = "ipfs://QmbVSKbFVYZJJo1gQTVhvjviX1eBfsVgRHSog8CWtadPw2";
        string memory actualURI = bNeFT.tokenURI(0);
        assert(keccak256(abi.encodePacked(expectedURI)) == keccak256(abi.encodePacked(actualURI)));

        string memory expectedName = "DeFi_NFT";
        string memory actualName = bNeFT.name();
        assert(keccak256(abi.encodePacked(expectedName)) == keccak256(abi.encodePacked(actualName)));

        string memory expectedSymbol = "BNeFT";
        string memory actualSymbol = bNeFT.symbol();
        assert(keccak256(abi.encodePacked(expectedSymbol)) == keccak256(abi.encodePacked(actualSymbol)));

    }
    function testMint() public {
        vm.deal(USER_1, 1 ether);
        vm.prank(USER_1);
        bNeFT.mint{value: 0.01 ether}();
        assert(bNeFT.ownerOf(0) == USER_1);
        assert(bNeFT.getTokenIDCounter() == 1);
    }

    function testMintInsufficientFunds() public {
        vm.deal(USER_1, 1 ether);
        vm.prank(USER_1);
        vm.expectRevert(BNeFT.InsufficientFunds.selector);
        bNeFT.mint{value: 0.001 ether}();
    }

    function testMintExceedsMaxSupply() public {
        vm.deal(USER_1, 1000 ether);
        vm.startPrank(USER_1);
        for (uint256 i = 0; i < bNeFT.getMaxSupply(); i++) {
            bNeFT.mint{value: 0.01 ether}();
        }
        vm.expectRevert(BNeFT.ExceedsMaxSupply.selector);
        bNeFT.mint{value: 0.01 ether}();
        vm.stopPrank();
    }

    function testMintZeroValue() public {
        vm.deal(USER_1, 1 ether);
        vm.prank(USER_1);
        vm.expectRevert(BNeFT.InsufficientFunds.selector);
        bNeFT.mint{value: 0 ether}();
    }
}