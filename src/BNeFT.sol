// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.19;

import {ERC721} from "lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol";

contract BNeFT is ERC721 {

    event Minted(uint256 tokenId);

    uint256 private s_tokenIDCounter;
    uint256 public constant MAX_SUPPLY = 10000;
    uint256 public constant NFT_MINT_FEE = 0.01 ether;

    error ExceedsMaxSupply();
    error InsufficientFunds();

    constructor () ERC721("DeFi_NFT", "BNeFT") {
        s_tokenIDCounter = 0;
    }

    function mint() public payable {

        if (msg.value < NFT_MINT_FEE) {
            revert InsufficientFunds();
        }

        if (s_tokenIDCounter >= MAX_SUPPLY) {
            revert ExceedsMaxSupply();
        }
        emit Minted(s_tokenIDCounter);
        _safeMint(msg.sender, s_tokenIDCounter);
        s_tokenIDCounter++;
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        return "ipfs://QmbVSKbFVYZJJo1gQTVhvjviX1eBfsVgRHSog8CWtadPw2";

    }

    //GetterFunctions
    function getTokenIDCounter() public view returns (uint256) {
        return s_tokenIDCounter;
    }

    function getMaxSupply() public pure returns (uint256) {
        return MAX_SUPPLY;
    }

    function getMintFee() public pure returns (uint256) {
        return NFT_MINT_FEE;
    }
}



