pragma solidity ^0.8.10;

contract TestContract {

    function testFunction(bytes memory _params) public pure returns (string memory, string memory) {
        (string memory call1, string memory call2) = abi.decode(_params, (string, string));
        return (call1, call2);
    }
}
