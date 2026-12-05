import LeanVerify.Correctness
namespace LeanVerify
def aerotrust_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (aerotrust_aiExecute aerotrust_aiInitNode 101 5 true).isSome = true := by decide
example : aerotrust_aiExecute aerotrust_aiInitNode 101 5 false = none := by decide
example : aerotrust_aiExecute { aerotrust_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
