-- Grounded in mausamledger-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def mausamledger_aiQuotaCap : Nat := 10000
def mausamledger_aiEpochUnit : Nat := 100000
inductive MausamledgerAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
