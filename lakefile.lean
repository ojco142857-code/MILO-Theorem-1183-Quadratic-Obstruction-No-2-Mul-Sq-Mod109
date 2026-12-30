import Lake
open Lake DSL

package teorema_1183_no_2_mul_sq_109 where
  leanOptions := #[]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.36.0"

@[default_target]
lean_lib Teorema1183No2MulSq109 where
  roots := #[`Teorema1183No2MulSq109]

lean_lib Teorema1183No2MulSq109Verificado where
  roots := #[`Teorema1183No2MulSq109Verificado]
