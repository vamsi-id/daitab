pragma solidity ^0.4.24;

import "ds-test/test.sol";

import "./DaiTab.sol";

contract DaiTabTest is DSTest {
    DaiTab daitab;

    function setUp() public {
        daitab = new DaiTab();
    }

    function testFail_basic_sanity() public {
        assertTrue(false);
    }

    function test_basic_sanity() public {
        assertTrue(true);
    }
}
