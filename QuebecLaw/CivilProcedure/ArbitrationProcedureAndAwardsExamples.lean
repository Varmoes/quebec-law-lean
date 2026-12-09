import QuebecLaw.CivilProcedure.ArbitrationProcedureAndAwards

namespace QuebecLaw.CivilProcedure

example : article631CommencementDate true true 10 = some 10 := rfl
example : article632JurisdictionReviewRequestTimely true 30 = true := rfl
example : article632JurisdictionReviewRequestTimely true 31 = false := rfl
example : article633HearingMode true = .onRecordByAgreement := rfl
example : article634MaySeekCourtEvidenceAssistance false true = true := rfl
example : article635DefaultEffect true true false = .arbitrationEnds := rfl
example : article636PanelDecisionMadeByMajority 4 2 = false := rfl
example : article637FeesAndExpensesBorneEqually true = false := rfl
example : article638Effect = .bindingBetweenPartiesAndEligibleForHomologation := rfl
example : article639UrgentOrderWithinAuthority true 20 = true := rfl
example : article639UrgentOrderWithinAuthority true 21 = false := rfl
example : article639Effect = .bindingBetweenPartiesAndNotEligibleForHomologation := rfl
example : article640ArbitratorMayAlterStayOrRevoke false true false = false := rfl
example : article641MayAwardReparationAndCosts true true false = false := rfl
example : ArbitrationAwardFormFacts.article642RequirementsMet ⟨true, true, false, true⟩ =
    false := rfl
example : article642DeadlineAdjustmentRoute false true = .courtOnPartyOrArbitratorRequest := rfl
example : article643PartyRequestPermitted (.interpretSpecificPassage false) 10 = false := rfl
example : article644ConfidentialityAndDeliberativeSecrecyPreserved true = false := rfl
example : article645CourtMayReviewMeritsOnHomologation = false := rfl
example : article646RefusalExtent false (.scopeExceeded true) = .refuseOnlySeverableIrregularProvision :=
  rfl
example : article646RefusalExtent true .partyLackedCapacity = .refusalNotEstablishedOnThisGround :=
  rfl
example : article646RefusalExtent true .contraryToPublicOrder = .refusalAvailable := rfl
example : article647MayDenyHomologationOfInterimMeasure false true = true := rfl
example : article648CourtMayStayToAllowCure false true = false := rfl
example : InternationalArbitrationInterpretiveMaterial.uncitralModelLawAndAmendments ∈
    article649MaterialsMayBeConsidered true := by decide
example : InternationalTradeConnectingFacts.article650ListedGroundMet ⟨false, false, false, false, true⟩ =
    true := rfl

end QuebecLaw.CivilProcedure
