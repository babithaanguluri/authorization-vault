const hre = require("hardhat");

async function main() {
  const [deployer, signer] = await hre.ethers.getSigners();

  console.log("Deployer:", deployer.address);
  console.log("Signer:", signer.address);
  console.log("Chain ID:", (await hre.ethers.provider.getNetwork()).chainId);

  const AuthorizationManager = await hre.ethers.getContractFactory("AuthorizationManager");
  const authManager = await AuthorizationManager.deploy(signer.address);
  await authManager.waitForDeployment();

  const SecureVault = await hre.ethers.getContractFactory("SecureVault");
  const vault = await SecureVault.deploy(await authManager.getAddress());
  await vault.waitForDeployment();

  console.log("AuthorizationManager:", await authManager.getAddress());
  console.log("SecureVault:", await vault.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});