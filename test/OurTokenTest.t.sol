// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test, console} from "forge-std/Test.sol";
import {DeployOurToken} from "../script/DeployOurToken.s.sol";
import {OurToken} from "../src/OurToken.sol";
import {StdCheats} from "forge-std/StdCheats.sol";


contract OurTokenTest is Test {

    OurToken public ourToken;
    DeployOurToken public deployer;

    address bob = makeAddr("Bob");
    address alice = makeAddr("Alice");
    uint256 public constant STARTING_BALANCE = 100 ether;

    function setUp() public {
        deployer = new DeployOurToken();
        ourToken = deployer.run();

        vm.prank(msg.sender);
        ourToken.transfer(bob, STARTING_BALANCE);
    }

    function testBobBalance() public {
        assertEq(STARTING_BALANCE, ourToken.balanceOf(bob));
    }
    
    function testAllowances() public {
        //transferFrom
        uint256 initialAllowance = 1000;
        uint256 transferAmount = 500;

        vm.prank(bob);
        ourToken.approve(alice, initialAllowance);

        vm.prank(alice);
        ourToken.transferFrom(bob, alice, transferAmount);

        assertEq(ourToken.balanceOf(alice), transferAmount);
        assertEq(ourToken.balanceOf(bob), STARTING_BALANCE - transferAmount);
    }

    // ---- Token Metadata ----

    function testTokenName() public view {
        assertEq(ourToken.name(), "Our Token");
    }

    function testTokenSymbol() public view {
        assertEq(ourToken.symbol(), "DARB");
    }

    function testTokenDecimals() public view {
        assertEq(ourToken.decimals(), 18);
    }

    // ---- Initial Supply ----

    function testInitialSupply() public view {
        assertEq(ourToken.totalSupply(), deployer.INITIAL_SUPPLY() * 10 ** ourToken.decimals());
    }

    // ---- Transfers ----

    function testTransfer() public {
        uint256 transferAmount = 50 ether;
        vm.prank(bob);
        ourToken.transfer(alice, transferAmount);

        assertEq(ourToken.balanceOf(alice), transferAmount);
        assertEq(ourToken.balanceOf(bob), STARTING_BALANCE - transferAmount);
    }

    function testTransferFailsInsufficientBalance() public {
        vm.prank(bob);
        vm.expectRevert();
        ourToken.transfer(alice, STARTING_BALANCE + 1);
    }

    // ---- Allowances ----

    function testApprovalSetsAllowance() public {
        vm.prank(bob);
        ourToken.approve(alice, 500);

        assertEq(ourToken.allowance(bob, alice), 500);
    }

    function testTransferFromFailsWithoutApproval() public {
        vm.prank(alice);
        vm.expectRevert();
        ourToken.transferFrom(bob, alice, 100);
    }

    function testTransferFromFailsExceedingAllowance() public {
        vm.prank(bob);
        ourToken.approve(alice, 100);

        vm.prank(alice);
        vm.expectRevert();
        ourToken.transferFrom(bob, alice, 200);
    }

    function testAllowanceDecreasesAfterTransferFrom() public {
        uint256 initialAllowance = 1000;
        uint256 transferAmount = 400;

        vm.prank(bob);
        ourToken.approve(alice, initialAllowance);

        vm.prank(alice);
        ourToken.transferFrom(bob, alice, transferAmount);

        assertEq(ourToken.allowance(bob, alice), initialAllowance - transferAmount);
    }
}