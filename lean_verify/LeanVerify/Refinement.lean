import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_chipsInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (qmoosa_chipsExecute qmoosa_chipsInitNode 101 5 true).isSome = true := by decide
example : qmoosa_chipsExecute qmoosa_chipsInitNode 101 5 false = none := by decide
example : qmoosa_chipsExecute { qmoosa_chipsInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
