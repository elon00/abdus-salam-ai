import LeanVerify.Correctness
namespace LeanVerify
def abdus_salam_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (abdus_salam_aiDisburse abdus_salam_aiInitReserve 7 200).isSome = true := by decide
example : abdus_salam_aiDisburse abdus_salam_aiInitReserve 9 200 = none := by decide
example : abdus_salam_aiDisburse abdus_salam_aiInitReserve 7 600 = none := by decide
end LeanVerify
