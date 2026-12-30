import Mathlib.Data.ZMod.Basic
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.NormNum.Prime


/-!
# Prelogro — Teorema #1183 de MILO (no_2_mul_sq_109)
Origen: `FORMAL_N3/EscaleraSuperiorYMod289_61_8_83.lean` (L84–L99).
Generado automáticamente sin cuota de IA por `PRUEBAS/preparar_prelogros_milo.py`.
-/

namespace CuadradosMagicos3x3.Nivel3.Seccion8_83

/-!
Bloque separado y autocontenido para la Sección 8.83 (`EscaleraSuperiorYMod289_61`):
Extensión puramente algebraica de la Sección 8.82 (sin barrido finito ni `native_decide`)
a los primos de escape superiores `p ∈ {61, 73, 97, 109, 113}` en `17 ∣ m_G` (`m_0 = 9`
y `m_0 = 1`) y obstrucción `mod 289` sin cota de `N_*` para el quinto primo de escape `p = 61`:

1. `escalera_d_prima_61_a_113` *(condición necesaria + exclusión algebraica de compuestos `< 113`)*:
   Para `G = d' * G_1` impar con `17 ∤ G`, sin factores primos `q ≡ 3 (mod 4)`,
   `¬ IsSquare (G : ZMod 17)` e `IsSquare (G_1 : ZMod 17)`, el único compuesto `< 113` es
   `65 = 5 * 13` (ya excluido en cuanto `5 ∤ G`), dando la cascada exacta:
   - `¬ 5, 29, 37, 41, 61 ∣ G → 73 ≤ d'`;
   - `+ ¬ 73 ∣ G → 97 ≤ d'`;
   - `+ ¬ 97 ∣ G → 109 ≤ d'`;
   - `+ ¬ 109 ∣ G → 113 ≤ d'`.
2. `saltos_algebraicos_m0_nueve_hasta_77B` *(exclusiones por carácter cuadrático en `m_0 = 9`)*:
   Mediante `IsSquare (2 * N_* : ZMod p)` para `p ∈ {61, 73, 97, 109}`:
   - `d' ≥ 73` (`IsSquare (N_* : ZMod 61)`): **`32.158.046.346 ≤ N_*`**;
   - `d' ≥ 97` (`+ ¬ IsSquare (N_* : ZMod 73)`): **`56.778.956.289 ≤ N_*`**;
   - `d' ≥ 109` (`+ ¬ IsSquare (N_* : ZMod 97)`): **`71.696.331.138 ≤ N_*`**;
   - `d' ≥ 113` (`+ IsSquare (N_* : ZMod 109)`): **`77.054.999.772 ≤ N_*`**.
3. `saltos_m0_uno_73_a_113` *(paralelo en `m_0 = 1`)*:
   Acoplando `41761 ≤ G_1` con `G^2 ≤ 2601 N_*`:
   `73 ≤ d' → 3.573.116.261 ≤ N_*`, `97 ≤ d' → 6.308.772.921 ≤ N_*`,
   `109 ≤ d' → 7.966.259.016 ≤ N_*` y `113 ≤ d' → 8.561.666.642 ≤ N_*`.
4. `obstruccion_mod289_primo_escape_61` *(exclusión modular sin cota de `N_*` en rama alineada)*:
   Para `p = 61 = 5^2 + 6^2`, `h_61 = (-11/61, 60/61) = (123, 91) ∈ (ZMod 289)^2` tiene
   semiperíodo exacto `136` y cierra **132/136 clases** `mod 289`, dejando únicamente
   `a ∈ {7, 61, 75, 129} (mod 136)` (excluye incondicionalmente `a ∈ {1, ..., 6}`).
- Cero `sorry`, cero `sorryAx`, sin `native_decide`; solo axiomas estándar.
-/

local instance : Fact (Nat.Prime 17) := ⟨by norm_num⟩

theorem no_2_mul_sq_109 (n : ZMod 109) (h : IsSquare n) (hn : n ≠ 0) :
    ¬ IsSquare ((2 : ZMod 109) * n) := by
  have hne1 : ((2 : ZMod 109)) ^ 54 ≠ 1 := by decide
  have h02 : (0 : ZMod 109) ≠ 2 := by decide
  have : Fact (Nat.Prime 109) := ⟨by norm_num⟩
  rintro ⟨y, hy⟩
  rcases h with ⟨x, hx⟩
  have hxne : x ≠ 0 := by intro h0; rw [h0, mul_zero] at hx; exact hn hx
  have h2sq : (y / x) ^ 2 = (2 : ZMod 109) := by
    rw [div_pow, div_eq_iff (pow_ne_zero 2 hxne), sq, sq, ← hy, ← hx]
  have h54 : ((2 : ZMod 109)) ^ 54 = 1 := by
    rw [← h2sq, ← pow_mul]
    have hyne : y / x ≠ 0 := by
      intro h0; exact h02 (by simpa [h0] using h2sq)
    exact ZMod.pow_card_sub_one_eq_one hyne
  exact hne1 h54

end CuadradosMagicos3x3.Nivel3.Seccion8_83
