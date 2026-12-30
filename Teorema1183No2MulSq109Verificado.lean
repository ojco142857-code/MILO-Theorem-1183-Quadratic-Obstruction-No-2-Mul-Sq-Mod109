import Teorema1183No2MulSq109

namespace Teorema1183No2MulSq109Verificado

open CuadradosMagicos3x3.Nivel3.Seccion8_83

/-- Puente directo al Teorema #1183 de MILO (`no_2_mul_sq_109`). -/
theorem teorema_1183_no_2_mul_sq_109 (n : ZMod 109) (h : IsSquare n) (hn : n ≠ 0) :
    ¬ IsSquare ((2 : ZMod 109) * n) :=
  no_2_mul_sq_109 n h hn

/-- Motor 1: criterio de Euler exacto para 2 en F_109 (109 ≡ 5 mod 8 y 2^54 = -1). -/
theorem motor1_criterio_euler_2_mod_109 :
    Nat.Prime 109 ∧ 109 % 8 = 5 ∧ ((2 : ZMod 109)) ^ 54 = (-1 : ZMod 109) := by
  exact ⟨by norm_num, by decide, by decide⟩

/-- Motor 2: necesidad de n ≠ 0 (para n = 0, 2 * 0 = 0 sí es cuadrado en ZMod 109). -/
theorem motor2_necesidad_n_ne_zero :
    IsSquare ((2 : ZMod 109) * 0) := by
  exact ⟨0, by decide⟩

/-- Motor 3: testigos explícitos de exclusión para n = 1, n = 4 y n = 9 en ZMod 109. -/
theorem motor3_testigos_exclusion_109 :
    ¬ IsSquare (2 : ZMod 109) ∧ ¬ IsSquare (8 : ZMod 109) ∧ ¬ IsSquare (18 : ZMod 109) := by
  refine ⟨?_, ?_, ?_⟩
  · have h := no_2_mul_sq_109 1 ⟨1, by decide⟩ (by decide)
    simpa using h
  · have h := no_2_mul_sq_109 4 ⟨2, by decide⟩ (by decide)
    have heq : (2 : ZMod 109) * 4 = 8 := by decide
    rwa [heq] at h
  · have h := no_2_mul_sq_109 9 ⟨3, by decide⟩ (by decide)
    have heq : (2 : ZMod 109) * 9 = 18 := by decide
    rwa [heq] at h

/-- Teorema Maestro #1183. -/
theorem teorema_maestro_1183 :
    (∀ n : ZMod 109, IsSquare n → n ≠ 0 → ¬ IsSquare ((2 : ZMod 109) * n)) ∧
    (Nat.Prime 109 ∧ 109 % 8 = 5 ∧ ((2 : ZMod 109)) ^ 54 = (-1 : ZMod 109)) ∧
    IsSquare ((2 : ZMod 109) * 0) :=
  ⟨teorema_1183_no_2_mul_sq_109, motor1_criterio_euler_2_mod_109, motor2_necesidad_n_ne_zero⟩

#print axioms teorema_1183_no_2_mul_sq_109
#print axioms motor1_criterio_euler_2_mod_109
#print axioms motor2_necesidad_n_ne_zero
#print axioms motor3_testigos_exclusion_109
#print axioms teorema_maestro_1183

end Teorema1183No2MulSq109Verificado
