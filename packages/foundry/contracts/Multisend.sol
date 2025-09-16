//SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import { console2 } from "../lib/forge-std/src/console2.sol";
import { IERC20 } from "@openzeppelin/contracts/token/ERC20/IERC20.sol"; // 引入IERC20接口

// Good luck!
contract Multisend {
    // Event declarations
    event SuccessfulETHTransfer(address _sender, address payable[] _receivers, uint256[] _amounts);
    event SuccessfulTokenTransfer(
        address indexed _sender, address[] indexed _receivers, uint256[] _amounts, address _token
    );

    //sendETH which takes an array of payable addresses that represents the recipients and an array of uint amounts representing the amount to send to each address in the array of recipients.
    function sendETH(address payable[] calldata recipients, uint256[] calldata amounts) external payable {
        require(recipients.length == amounts.length, "Multisend: recipients and amounts length mismatch");

        // Calculate total amount to be sent
        uint256 totalAmount = 0;
        for (uint256 i = 0; i < amounts.length; i++) {
            totalAmount += amounts[i];
        }

        // Check if enough ETH was sent with the transaction
        require(msg.value == totalAmount, "Multisend: incorrect ETH amount sent");

        for (uint256 i = 0; i < recipients.length; i++) {
            (bool success,) = recipients[i].call{ value: amounts[i] }("");
            require(success, "Multisend: ETH transfer failed");
        }
        // Emit an event called SuccessfulETHTransfer(address _sender, address payable[] _receivers, uint256[] _amounts).

        emit SuccessfulETHTransfer(msg.sender, recipients, amounts);
    }

    //sendTokens which takes an array of addresses that represents the recipients and an array of uint amounts representing the amount to send to each address in the array of recipients.
    function sendTokens(address[] calldata recipients, uint256[] calldata amounts, address token) external {
        if (recipients.length != amounts.length) {
            revert("Multisend: recipients and amounts length mismatch");
        }

        for (uint256 i = 0; i < recipients.length; i++) {
            //注释
            bool success = IERC20(token).transferFrom(msg.sender, recipients[i], amounts[i]);
            require(success, "Multisend: Token transfer failed");
        }
        // Emit an event called SuccessfulTokenTransfer(address _sender, address[] _receivers, uint256[] _amounts, address _token).

        emit SuccessfulTokenTransfer(msg.sender, recipients, amounts, token);
    }
}
