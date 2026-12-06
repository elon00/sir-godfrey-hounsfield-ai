import LeanVerify.Correctness
namespace LeanVerify
def sir_godfrey_hounsfield_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (sir_godfrey_hounsfield_aiDisburse sir_godfrey_hounsfield_aiInitReserve 7 200).isSome = true := by decide
example : sir_godfrey_hounsfield_aiDisburse sir_godfrey_hounsfield_aiInitReserve 9 200 = none := by decide
example : sir_godfrey_hounsfield_aiDisburse sir_godfrey_hounsfield_aiInitReserve 7 600 = none := by decide
end LeanVerify
