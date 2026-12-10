import QuebecLaw.InuitNaskapiHealthServices.Provisions631To840

namespace QuebecLaw.InuitNaskapiHealthServices.Provisions631To840

private def verified (label : String) : Context :=
  ⟨fun provision => provision = label⟩

example : immediateNationalPublicHealthNotice (verified "375") False True True :=
  ⟨rfl, Or.inr trivial, trivial⟩

example : interimQuarterlyBudget (verified "389") True 101 (101 / 4) :=
  ⟨rfl, trivial, rfl⟩

example : agencyReportTablingDeadline (verified "392") false 20 50 80 :=
  ⟨rfl, by decide⟩

example : agencyBoardParityPresumption (verified "397.0.1") 8 7 :=
  ⟨rfl, by decide, by decide⟩

example : ¬ agencyBoardParityPresumption (verified "397.0.1") 8 6 :=
  fun h => (by decide : ¬ (8 ≤ (6 : Nat) + 1)) h.2.1

example : agencyBoardDecisionMajority (verified "410") 4 8 True :=
  ⟨rfl, by decide, Or.inr ⟨rfl, by decide, trivial⟩⟩

example : ¬ agencyBoardDecisionMajority (verified "410") 4 8 False := by
  intro h
  rcases h.2.2 with majority | tie
  · exact (by decide : ¬ (8 < 2 * (4 : Nat))) majority
  · exact tie.2.2

example : permitPredecisionObservations (verified "449") True 10 :=
  ⟨rfl, trivial, by decide⟩

example : ¬ adversePermitReviewDeadline (verified "450") True 61 :=
  fun h => (by decide : ¬ (61 ≤ (60 : Nat))) h.2.2

example : ¬ adversePermitReviewDeadline (verified "449") True 60 :=
  fun h => (by decide : "450" ≠ "449") h.1

example : preCommencementAssistanceDeeming (verified "483") True True 100 101 :=
  ⟨rfl, trivial, trivial, by decide⟩

end QuebecLaw.InuitNaskapiHealthServices.Provisions631To840
