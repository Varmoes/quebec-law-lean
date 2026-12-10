import QuebecLaw.TaxationAct.Provisions8291To8440

namespace QuebecLaw.TaxationAct.Provisions8291To8440

private def verified (s : String) : Context := ⟨fun x => x = s⟩

example : creditRepayment8292 (verified "1129.45.23") True True "1029.8.36.116" :=
  ⟨rfl, trivial, rfl, trivial⟩

example : ¬ creditRepayment8292 (verified "1129.45.23") True False "1029.8.36.116" :=
  fun h => h.2.2.2

example : ¬ creditRepayment8292 (verified "1129.45.24") True True "1029.8.36.116" := by
  intro h
  exact (by decide : "1129.45.23" ≠ "1129.45.24") h.1

example : ¬ assistanceTreatment8303 (verified "1129.45.34") True "II.6.13" :=
  fun h => h.2.2 rfl

example : cooperativeRevocationTax (verified "1129.45.47") True 1000 100 :=
  ⟨rfl, trivial, by decide⟩

example : educationAssistanceExcess (verified "1129.66.3") 3601 1 :=
  ⟨rfl, by decide, by decide⟩

example : ¬ educationAssistanceExcess (verified "1129.66.3") 3600 0 :=
  fun h => (by decide : ¬ ((3600 : Std.Internal.Rat) < 3600)) h.2.1

example : renunciationTransitionAgreement (verified "1129.61.1") True 20201231 :=
  ⟨rfl, trivial, by decide, by decide⟩

example : ¬ renunciationTransitionAgreement (verified "1129.61.1") True 20210101 :=
  fun h => (by decide : ¬ (20210101 < (20210101 : Nat))) h.2.2.2

example : specifiedTrustRentalTax (verified "1129.78") True 10000 447 :=
  ⟨rfl, trivial, by decide⟩

example : shortCapitalTaxYear (verified "1134") 300 365 300 :=
  ⟨rfl, by decide, by decide⟩

example : ¬ shortCapitalTaxYear (verified "1134") 359 365 359 :=
  fun h => (by decide : ¬ (359 < (359 : Nat))) h.2.1

end QuebecLaw.TaxationAct.Provisions8291To8440
