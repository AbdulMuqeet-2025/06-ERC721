// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {AMNFT} from "../src/AMNFT.sol";

contract DeployAMNFT is Script {
    function run() external returns (AMNFT nft) {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(deployerPrivateKey);
        nft = new AMNFT();
        vm.stopBroadcast();
    }
}
