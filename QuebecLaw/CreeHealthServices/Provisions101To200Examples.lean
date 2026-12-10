import QuebecLaw.CreeHealthServices.Provisions101To200

namespace QuebecLaw.CreeHealthServices.Provisions101To200

private def verified (label : String) : HistoricalContext :=
  ⟨fun provision => provision = label⟩

example : clinicalDepartmentHeadEligibility (verified "71") False False True True 4 :=
  ⟨rfl, Or.inr (Or.inr ⟨trivial, trivial⟩), by decide⟩

example : ¬ clinicalDepartmentHeadEligibility (verified "71") True False True True 5 :=
  fun h => (by decide : ¬ (5 ≤ (4 : Nat))) h.2.2

example : unauthorizedInstitutionContractNullity (verified "75") True True False :=
  ⟨rfl, trivial, trivial, id⟩

example : publicExecutiveDismissalVote (verified "106") True 6 9 :=
  ⟨rfl, trivial, by decide, by decide, by decide⟩

example : ¬ publicExecutiveDismissalVote (verified "106") True 5 9 :=
  fun h => (by decide : ¬ (2 * 9 ≤ 3 * (5 : Nat))) h.2.2.2.2

example : mandatoryProfessionalCouncil (verified "111") False True 5 :=
  ⟨rfl, Or.inr ⟨trivial, by decide⟩⟩

example : physicianDentistContestationPeriod (verified "132") True True 60 :=
  ⟨rfl, trivial, trivial, by decide⟩

example : ¬ physicianDentistContestationPeriod (verified "131") True True 60 :=
  fun h => (by decide : "132" ≠ "131") h.1

example : institutionPermitDuration (verified "139") true 24 331 :=
  ⟨rfl, rfl, rfl⟩

end QuebecLaw.CreeHealthServices.Provisions101To200
