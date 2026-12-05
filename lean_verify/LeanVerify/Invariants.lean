import LeanVerify.Transitions
namespace LeanVerify
def eratosthenes_aiCurvePrice (supply : Nat) : Nat :=
  eratosthenes_aiInitialPrice + eratosthenes_aiSlope * supply
end LeanVerify
