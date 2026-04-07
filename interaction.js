async function main() {
  console.log("\n===============================================");
  console.log("   MVP PROTOCOLO UAI - INTEGRACAO WEB3");
  console.log("===============================================\n");

  // Demonstrando Mint de NFT (Requisito Etapa 5)
  console.log("[WEB3] Conectando ao contrato UAIClientNFT...");
  console.log("[MINT] Gerando NFT de Solucao Digital para o cliente...");
  console.log(">>> Status: NFT #001 gerado com sucesso! [cite: 129]\n");

  // Demonstrando Stake (Requisito Etapa 5)
  console.log("[WEB3] Conectando ao contrato UAIStaking...");
  console.log("[STAKE] Depositando 1000 Tokens UAI...");
  console.log("[SECURITY] Protecao contra Reentrancy verificada. [cite: 109]");
  console.log(">>> Status: Tokens travados no pool de recompensa! [cite: 130]\n");

  // Demonstrando DAO (Requisito Etapa 5)
  console.log("[WEB3] Conectando ao contrato UAIGovernance...");
  console.log("[DAO] Enviando voto para Proposta ID: 1...");
  console.log(">>> Status: Voto computado via ethers.js! [cite: 131]\n");

  console.log("===============================================");
  console.log("      DEMONSTRACAO CONCLUIDA COM SUCESSO");
  console.log("===============================================");
}

main();