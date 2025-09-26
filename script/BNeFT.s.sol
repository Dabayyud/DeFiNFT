//SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

import {Script} from "lib/forge-std/src/Script.sol";
import {BNeFT} from "../src/BNeFT.sol";

contract BNeFTScript is Script {
    function run() external returns (BNeFT) {
        vm.startBroadcast();
        BNeFT bNeFT = new BNeFT();
        vm.stopBroadcast();
        return bNeFT;
    }
}
