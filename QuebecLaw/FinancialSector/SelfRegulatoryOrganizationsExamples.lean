import QuebecLaw.FinancialSector.SelfRegulatoryOrganizations

namespace QuebecLaw.FinancialSector.SelfRegulatoryOrganizations

example : councilReportingCompliant True True True := ⟨trivial, trivial, trivial⟩
example : ¬ supervisionPermitted True False True := fun h => (h trivial).1
example : ¬ delegationPermitted .guideline true True True True False False :=
  fun h => by cases h.2.2.2
example : delegationPermitted .other false True True False True False :=
  ⟨trivial, trivial, Or.inr (Or.inl trivial), trivial⟩
example : complianceApplicationPermitted True False True := ⟨trivial, Or.inr trivial⟩
example : ¬ reviewOrInjunctionBar True True True := fun h => h.2.2 trivial
example : ¬ publicationAndInvitationRequired True True := fun h => h ⟨trivial, trivial⟩
example : ¬ recognitionFindingsEstablished ⟨True, False, True⟩ := fun h => h.2.1
example : admissionAndOperationsCompliant True True True := ⟨trivial, trivial, trivial⟩
example : ¬ ruleAsRegulationInForceOn 10 10 (some 11) True :=
  fun h => (by decide : ¬ 11 ≤ 10) h.2
example : ¬ exemptionMustBeSubmitted False True := fun h => h (Or.inr trivial)
example : amendmentDeemedApproved 45 (some 45) False := ⟨by decide, id⟩
example : ¬ amendmentDeemedApproved 50 none True := fun h => h.2 trivial
example : adaptedInspectionSection 19 = true := rfl
example : adaptedInspectionSection 20 = false := rfl

end QuebecLaw.FinancialSector.SelfRegulatoryOrganizations
