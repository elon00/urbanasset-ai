import LeanVerify.Correctness
namespace LeanVerify
def urbanasset_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (urbanasset_aiExecute urbanasset_aiInitNode 101 5 true).isSome = true := by decide
example : urbanasset_aiExecute urbanasset_aiInitNode 101 5 false = none := by decide
example : urbanasset_aiExecute { urbanasset_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
