const hre = require("hardhat");

async function main() {

  const [owner] = await hre.ethers.getSigners();

  // desplegar NFT
  const NFT = await hre.ethers.getContractFactory("CuadroNFT");
  const nft = await NFT.deploy();

  await nft.waitForDeployment();

  console.log("NFT deployed:", await nft.getAddress());

  // crear NFT
  await nft.mint(owner.address);

  console.log("NFT creado");

  // desplegar vault
  const Vault = await hre.ethers.getContractFactory("FractionalVault");

  const vault = await Vault.deploy(await nft.getAddress(), 1);

  await vault.waitForDeployment();

  console.log("Vault deployed:", await vault.getAddress());
}

main();