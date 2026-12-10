import QuebecLaw.TrustCompanies.RulemakingAndAdministrativePenalties

open QuebecLaw.TrustCompanies.RulemakingAndAdministrativePenalties

example : annualAdministrationContribution 100 1000 1 4 350 1 :=
  ⟨by decide, by decide, by decide, by decide⟩

example : ¬ regulationMakingCompliant 29 True True False True := fun h => by
  have impossible := h.1
  change 30 ≤ 29 at impossible
  omega

example : prohibitedHoldingOutOrName False False True False True :=
  ⟨id, Or.inr (Or.inl trivial)⟩

example : informationPenaltyDollars .naturalPerson = 250 := rfl

example : prudentialPenaltyDollars .other = 5000 := rfl

example : ¬ barFromPriorOffenceStatement True True False True := fun h => h.2.2.1

example : ¬ directorOrOfficerSolidarilyLiable True True True := fun h => h.2.2 trivial

example : recoveryCertificateMayIssue .finalTribunalConfirmation True False False 30 :=
  ⟨trivial, Or.inr (by decide)⟩
