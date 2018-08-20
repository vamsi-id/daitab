pragma solidity ^0.4.24;

import "ds-auth/auth.sol";
import "erc20/erc20.sol";

contract DaiTab is DSAuth, ERC20 {
    ERC20 dai;

    struct Host {
        address addr;
        string name;
    }

    mapping(uint => Host) hosts;
    uint nextId;

    mapping(address => mapping(bytes32 => uint)) coupons;
    mapping(address => uint) wallet;

    constructor(address _DAI) public {
        dai = ERC20(_DAI);
    }

    event TabPaid(uint _hostId, uint _checkId, uint _tab);

    modifier isHost(uint _hostId) {
        require(msg.sender == hosts[_hostId].addr);
        _;
    }

    function newHost(address _address, string _name) public auth returns(uint) {
        nextId++;
        hosts[nextId].addr = _address;
        hosts[nextId].name = _name;

        return nextId;
    }

    function changeHostAddress(uint _hostId, address _address) public isHost(_hostId) {
        hosts[_hostId].addr = _address;
    }

    function updateHostName(uint _hostId, string _name) public isHost(_hostId) {
        hosts[_hostId].name = _name;
    }

    function calcCouponId(
        address _guest, 
        uint _hostId, 
        uint _expiry
    ) 
        public 
        returns(bytes32 _couponId) 
    {
        _couponId = keccak256(abi.encodePacked(_guest, _hostId, _expiry));
    }

    function addCoupon(
        address _guest, 
        uint _hostId, 
        uint _expiry,
        uint _amount
    ) 
        public
        returns(bytes32 _couponId)
    {
        _couponId = calcCouponId(_guest, _hostId, _expiry);
        coupons[msg.sender][_approval] = _amount;
    }

    function loadBalance(uint _balance) {
        // collect dai
        // increase balance of promoter address
    }

    function withdrawBalance(uint _balance) {
        // send dai
        // decrease balance of promoter address
    }

    function payTab(uint _hostId, uint _tab, uint _expiry) public returns (bool _success) {
        // read total tab amount to pay
        // calculate couponid - msg.sender, hostid, expiry
        // check coupon expiry < now
        // check remaining usable amount on coupon
        // check if promoter has sufficient balance to process coupon
        // check if guest has sufficient dai balance to pay tab
        // debit remaining amount from guest's dai balance
        // remove used amount from coupon
        // send total tab amount to the guest address

        emit TabPaid(_hostId, _checkId, _tab);
    }

}