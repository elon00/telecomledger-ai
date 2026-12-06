import LeanVerify.Correctness
namespace LeanVerify
def telecomledger_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (telecomledger_aiExecute telecomledger_aiInitNode 101 5 true).isSome = true := by decide
example : telecomledger_aiExecute telecomledger_aiInitNode 101 5 false = none := by decide
example : telecomledger_aiExecute { telecomledger_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
