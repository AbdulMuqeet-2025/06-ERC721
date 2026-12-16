// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {AMNFT} from "../src/AMNFT.sol";

contract AMNFTTest is Test {
    AMNFT public nft;

    address public owner = address(this);
    address public alice = makeAddr("alice");
    address public bob = makeAddr("bob");

    function setUp() public {
        nft = new AMNFT();
    }

    function testCollectionMetadata() public view {
        assertEq(nft.name(), "AM NFT");
        assertEq(nft.symbol(), "AMNFT");
    }

    function testMintNFT() public {
        uint256 tokenId = nft.mintNFT(alice, "ipfs://metadata/1");

        assertEq(tokenId, 1);
        assertEq(nft.ownerOf(tokenId), alice);
        assertEq(nft.tokenURI(tokenId), "ipfs://metadata/1");
    }

    function testTokenIdsIncrement() public {
        uint256 firstTokenId = nft.mintNFT(alice, "ipfs://metadata/1");
        uint256 secondTokenId = nft.mintNFT(bob, "ipfs://metadata/2");

        assertEq(firstTokenId, 1);
        assertEq(secondTokenId, 2);
    }

    function testOnlyOwnerCanMint() public {
        vm.prank(alice);

        vm.expectRevert();
        nft.mintNFT(bob, "ipfs://metadata/1");
    }

    function testMintToZeroAddressReverts() public {
        vm.expectRevert();
        nft.mintNFT(address(0), "ipfs://metadata/1");
    }

    function testOwnerIsDeployer() public view {
        assertEq(nft.owner(), owner);
    }

    function testTransferNFT() public {
        uint256 tokenId = nft.mintNFT(alice, "ipfs://metadata/1");

        vm.prank(alice);
        nft.transferFrom(alice, bob, tokenId);

        assertEq(nft.ownerOf(tokenId), bob);
    }
}
