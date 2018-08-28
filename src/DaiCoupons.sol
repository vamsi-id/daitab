pragma solidity ^0.4.24;

import "ds-auth/auth.sol";
import "erc20/erc20.sol";

contract DaiCoupons is DSAuth, ERC20 {
    ERC20 dai;

    struct Merchant {
        address addr;
        string name;
    }

    mapping(uint => Merchant) merchants;
    uint nextId;

    mapping(address => mapping(bytes32 => uint)) coupons;
    mapping(address => uint) wallet;

    constructor(address _DAI) public {
        dai = ERC20(_DAI);
    }

    event CouponPaid(uint _merchantId, uint _checkId, uint _coupon, uint _tab);

    modifier isMerchant(uint _merchantId) {
        require(msg.sender == merchants[_merchantId].addr);
        _;
    }

    function newMerchant(address _address, string _name) public auth returns(uint) {
        nextId++;
        merchants[nextId].addr = _address;
        merchants[nextId].name = _name;

        return nextId;
    }

    function changeMerchantAddress(uint _merchantId, address _address) public isMerchant(_merchantId) {
        merchants[_merchantId].addr = _address;
    }

    function updateMerchantName(uint _merchantId, string _name) public isMerchant(_merchantId) {
        merchants[_merchantId].name = _name;
    }

    function calcCouponId(
        address _guest, 
        uint _merchantId, 
        uint _expiry
    ) 
        public 
        returns(bytes32 _couponId) 
    {
        _couponId = keccak256(abi.encodePacked(_guest, _merchantId, _expiry));
    }

    function addCoupon(
        address _guest, 
        uint _merchantId, 
        uint _expiry,
        uint _amount
    ) 
        public
        returns(bytes32 _couponId)
    {
        _couponId = calcCouponId(_guest, _merchantId, _expiry);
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

    function payTab(uint _merchantId, uint _tab, uint _expiry) public returns (bool _success) {
        // read total tab amount to pay
        // calculate couponid - msg.sender, merchantid, expiry
        // check coupon expiry < now
        // check remaining usable amount on coupon
        // check if promoter has sufficient balance to process coupon
        // check if guest has sufficient dai balance to pay tab
        // debit remaining amount from guest's dai balance
        // remove used amount from coupon
        // send total tab amount to the guest address

        emit TabPaid(_merchantId, _checkId, _tab);
    }

}