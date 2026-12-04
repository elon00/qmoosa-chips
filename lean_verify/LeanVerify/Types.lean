-- Grounded in qmoosa-chips (canisters/qmoosa_chips_core/src/main.mo, canisters/x402_bazaar_canister/src/main.mo, postcss.config.js, tailwind.config.js)
namespace LeanVerify
def qmoosa_chipsQuotaCap : Nat := 10000
def qmoosa_chipsEpochUnit : Nat := 100000
inductive QmoosaChipsStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
