import { ethers } from "hardhat";

async function main() {
  const [owner, inspector] = await (ethers as any).getSigners();
  console.log("Account 1 (Owner):", owner.address);
  console.log("Account 2 (Inspector):", inspector.address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
