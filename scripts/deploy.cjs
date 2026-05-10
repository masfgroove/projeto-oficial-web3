const hre = require("hardhat");

async function main() {
  const [deployer] = await hre.ethers.getSigners();
  console.log("Fazendo deploy com a conta:", deployer.address);

  // Nome do seu contrato que compilamos
  const Token = await hre.ethers.getContractFactory("TokenProjeto1");
  const token = await Token.deploy();

  await token.waitForDeployment();

  console.log("Token implantado em:", await token.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});