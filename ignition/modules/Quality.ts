import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

const QualityModule = buildModule("QualityModule", (m) => {
  // Use Account 1 (0x59c6995e...) as the deployer so it becomes the Owner (quality-items)
  const deployer = m.getAccount(1);
  const quality = m.contract("QualityContract", [], { from: deployer });

  return { quality };
});

export default QualityModule;
