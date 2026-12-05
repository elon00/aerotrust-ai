-- Grounded in aerotrust-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def aerotrust_aiQuotaCap : Nat := 10000
def aerotrust_aiEpochUnit : Nat := 100000
inductive AerotrustAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
