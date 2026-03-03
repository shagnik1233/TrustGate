import { ethers } from "ethers";

async function main() {
  const rpcUrl = process.env.SEPOLIA_RPC_URL;
  const pk = process.env.PRIVATE_KEY;

  if (!rpcUrl || !pk) {
    throw new Error("Missing SEPOLIA_RPC_URL or PRIVATE_KEY in env");
  }

  const provider = new ethers.JsonRpcProvider(rpcUrl);
  const wallet = new ethers.Wallet(pk, provider);

  const address = await wallet.getAddress();
  const balance = await provider.getBalance(address);

  console.log("Deployer address:", address);
  console.log("Deployer balance (wei):", balance.toString());
}

main().catch((error) => {
  console.error(error);
  process.exit(1);
});
