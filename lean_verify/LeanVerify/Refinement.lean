import LeanVerify.Correctness
namespace LeanVerify
def interledger_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (interledger_kitMint interledger_kitInit 2 (2 * interledger_kitUnitCostWei)).isSome = true := by decide
example : interledger_kitMint { interledger_kitInit with locked := 2 } 1 interledger_kitUnitCostWei = none := by decide
example : interledger_kitAcceptOwner interledger_kitInit 0 = none := by decide
end LeanVerify
