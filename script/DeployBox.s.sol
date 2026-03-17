// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {BoxV1} from "../src/BoxV1.sol";
import {ERC1967Proxy} from "@Openzeppelin/openzeppelin-contracts/contracts/proxy/ERC1967/ERC1967Proxy.sol";

/// @title Deploy script for BoxV1
/// @author Sushobhan Pathare
/// @notice deploys the BoxV1 contract along with the Proxy contract
/// @dev ERC1967Proxy : Standard Proxy storge slots - These store the implementation contracts in special storage slots pf the Proxy contract
contract DeployBox is Script {
    function run() external returns (address) {
        address proxy = deployBox();
        return proxy;
    }

    function deployBox() public returns (address) {
        vm.startBroadcast();
        BoxV1 box = new BoxV1(); //implementation contract (Logic)
        ERC1967Proxy proxy = new ERC1967Proxy(address(box), "");
        vm.stopBroadcast();
        return address(proxy);
    }
}

// How can transparent proxies and UUPS proxies get around the function selector clash problem?
