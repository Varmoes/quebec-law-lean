import QuebecLaw.CivilProcedure.AppealsAndSubjectMatterJurisdiction

namespace QuebecLaw.CivilProcedure

example : ¬ article28_pilotProcedureRegulationRequirements True False True True True True :=
  fun requirements => requirements.2.1

example : ¬ article29_courtOfAppealIsDefaultForum True True := fun forum => forum.2 trivial

example : article30_valueAtIssue 100 10 5 none = 115 := rfl

example : article30_valueAtIssue 100 10 5 (some 8) = 8 := rfl

example : ¬ article30_belowLeaveThreshold 6000000 := fun below => Nat.lt_irrefl _ below

example : article31_appealAsOfRight True True .journalisticSourceConfidentiality :=
  ⟨trivial, trivial⟩

example : ¬ article31_proceedingStayed True True := fun stay => stay.2 trivial

example : ¬ article32_leaveException .pretrialDiscovery False := id

example : article33_superiorCourtExclusiveJurisdiction .classAction := trivial

example : article34_superiorCourtReviewAvailable .publicBody True True True :=
  ⟨trivial, Or.inr trivial⟩

example : article35_monetaryJurisdiction article35_baseLimits 7499999 false false =
    .courtOfQuebecExclusive := rfl

example : article35_monetaryJurisdiction article35_baseLimits 7500000 false false =
    .concurrentChoice := rfl

example : article35_monetaryJurisdiction article35_baseLimits 10000000 false false =
    .outsideCourtOfQuebecUnderArticle35 := rfl

example : article35_courtOfQuebecLosesJurisdiction article35_baseLimits none (some 10000000) :=
  Or.inr ⟨10000000, rfl, Nat.le_refl _⟩

example : ¬ article36_courtOfQuebecJurisdiction True True .recoverStatutoryDebt :=
  fun jurisdiction => jurisdiction.2 trivial

example : article37_mayHearRelatedApplication True True .suppletiveTutorship := ⟨trivial, trivial⟩

example : article37_1_surrogacyFiliationExclusiveJurisdiction False True := Or.inr trivial

example : ¬ article37_2_ancillaryCourtAuthority False True .legalTutorship :=
  fun authority => authority.1

example : ¬ article38_confinementExclusiveJurisdiction True True False :=
  fun jurisdiction => jurisdiction.2.2

example : ¬ article39_foreignDecisionRecognitionAndEnforcementExclusiveJurisdiction True False :=
  fun jurisdiction => jurisdiction.2

end QuebecLaw.CivilProcedure
