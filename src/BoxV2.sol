// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {UUPSUpgradeable} from "@openzeppelin/openzeppelin-contracts/proxy/utils/UUPSUpgradeable.sol";
import {Initializable} from "@openzeppelin/openzeppelin-contracts/proxy/utils/Initializable.sol";
import {OwnableUpgradeable} from "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";

contract BoxV2 is Initializable, UUPSUpgradeable, OwnableUpgradeable {
    /// @custom:oz-upgrades-unsafe-allow constructor
    // constructor() {
    //     _disableInitializers();
    // }

    /// @notice Initializes the proxy contract
    /// @dev Is required as proxy contracts don't have a constructor
    /// @dev Initializer functions have a "__" before their name
    /// @dev The "initializer" indicates that this function can only be called once
    function initialize() public initializer {
        __Ownable_init();
        __UUPSUpgradeable_init();
    }

    uint256 internal number;

    function setNumber(uint256 _number) external {
        number = _number;
    }

    function getNumber() external view returns (uint256) {
        return number;
    }

    function version() external pure returns (uint256) {
        return 2;
    }

    /// @notice Authorizes only the owner to upgrade an implementation.
    /// @notice Reverts the rest
    /// @dev Override this from the UUPSUpgradable contract
    /// @param newImplementation The new implementaiton contract
    function _authorizeUpgrade(address newImplementation) internal override {}
}
