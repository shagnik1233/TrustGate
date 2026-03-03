import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

const TrustGateModule = buildModule("TrustGateModule", (m) => {
  // If your constructor has parameters, pass them here instead of []
  const trustFund = m.contract("TrustFund", []);

  return { trustFund };
});

export default TrustGateModule;
