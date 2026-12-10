import QuebecLaw.QuebecSalesTax.Provisions1801To1940

namespace QuebecLaw.QuebecSalesTax.Provisions1801To1940

private def verified : Context := ⟨fun _ => True⟩

example : tireDutyContraventionFine verified True 200 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : ¬ tireDutyContraventionFine verified True 199 := by
  intro h
  exact (by decide : ¬ 200 ≤ 199) h.2.2.1

example : mandataryOngoingOffenceFine verified True 3 600 :=
  ⟨trivial, trivial, by decide⟩

example : immovableTransferBeforeJuly1992Exemption verified True True 19920630 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ immovableTransferBeforeJuly1992Exemption verified True True 19920701 := by
  intro h
  exact (by decide : ¬ 19920701 < 19920701) h.2.2.2

example : higherExchange2012 verified True True 20111231 20120101 150 200 50 :=
  ⟨trivial, trivial, trivial, by decide, by decide, by decide, by decide⟩

example : ¬ magazinePreJulyPaymentExemption ⟨fun _ => False⟩ True 19920630 := by
  intro h
  exact h.1

end QuebecLaw.QuebecSalesTax.Provisions1801To1940
