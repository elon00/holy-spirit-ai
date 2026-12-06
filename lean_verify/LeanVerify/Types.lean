-- Grounded in holy-spirit-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def holy_spirit_aiUnitCostWei : Nat := 1
def holy_spirit_aiMaxCap : Nat := 10000
def holy_spirit_aiDecimals : Nat := 9
inductive HolySpiritAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
