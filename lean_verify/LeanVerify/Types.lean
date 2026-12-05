-- Grounded in gossips-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gossips_gateUnitCostWei : Nat := 100000
def gossips_gateMaxCap : Nat := 10000
def gossips_gateDecimals : Nat := 18
inductive GossipsGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
