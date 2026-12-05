-- Grounded in edward-felten-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def edward_felten_aiUnitCostWei : Nat := 1
def edward_felten_aiMaxCap : Nat := 10000
def edward_felten_aiDecimals : Nat := 9
inductive EdwardFeltenAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
