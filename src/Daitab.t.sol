pragma solidity ^0.4.24;

import "ds-test/test.sol";

import "./Daitab.sol";

contract DaitabTest is DSTest {
    Daitab daitab;

    function setUp() public {
        daitab = new Daitab();
    }

    function testFail_basic_sanity() public {
        assertTrue(false);
    }

    function test_basic_sanity() public {
        assertTrue(true);
    }
}
