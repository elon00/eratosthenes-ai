import LeanVerify.Correctness
namespace LeanVerify
def eratosthenes_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (eratosthenes_aiDisburse eratosthenes_aiInitReserve 7 200).isSome = true := by decide
example : eratosthenes_aiDisburse eratosthenes_aiInitReserve 9 200 = none := by decide
example : eratosthenes_aiDisburse eratosthenes_aiInitReserve 7 600 = none := by decide
end LeanVerify
