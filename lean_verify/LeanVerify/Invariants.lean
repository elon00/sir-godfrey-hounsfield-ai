import LeanVerify.Transitions
namespace LeanVerify
def sir_godfrey_hounsfield_aiCurvePrice (supply : Nat) : Nat :=
  sir_godfrey_hounsfield_aiInitialPrice + sir_godfrey_hounsfield_aiSlope * supply
end LeanVerify
