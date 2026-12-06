-- Grounded in telecomledger-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def telecomledger_aiQuotaCap : Nat := 10000
def telecomledger_aiEpochUnit : Nat := 100000
inductive TelecomledgerAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
