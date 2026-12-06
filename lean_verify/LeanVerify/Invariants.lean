import LeanVerify.Transitions
namespace LeanVerify
def francis_bacon_aiCurvePrice (supply : Nat) : Nat :=
  francis_bacon_aiInitialPrice + francis_bacon_aiSlope * supply
end LeanVerify
