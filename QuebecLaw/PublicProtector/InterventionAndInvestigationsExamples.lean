import QuebecLaw.PublicProtector.InterventionAndInvestigations

namespace QuebecLaw.PublicProtector

example : isPublicBodyUnder14 .treasuryBoard = false := by decide
example : deemedPublicBodyUnder15 .treasuryBoardSecretariatStaff = true := by decide
example : deemedPublicBodyUnder15 (.santeQuebec true) = false := by decide
example : deemedPublicBodyUnder15 (.mobiliteInfraQuebec false) = false := by decide
example : delegateDeemedPartOfCoveredPrincipal true false = false := by decide
example : PublicProtectorInterventionBarFacts.interventionBarred
    ⟨false, true, true, false, false, false, false⟩ = false := by decide
example : PublicProtectorInterventionBarFacts.interventionBarred
    ⟨false, true, false, false, false, false, false⟩ = true := by decide
example : publicProtectorMustRefuseLateIntervention true true = false := by decide
example : publicProtectorMustTerminateOrRefuseWhenJudicialRemedyPursued true true = true := by decide
example : publicProtectorRefusalOrTerminationNoticeCompliant true true true false = false := by decide
example : publicProtectorRefusalOrTerminationNoticeCompliant true true false false = true := by decide
example : initialPublicProtectorHearingRecipient true = .publicBodyChiefExecutive := by decide
example : publicProtectorActorHasInquiryPowersExceptImprisonment true
    (.officeEmployeeOrPublicServant false) = false := by decide
example : adaptedCpcInvestigationRuleAppliesUnder25 284 = false := by decide
example : publicProtectorMustNotifyChiefExecutiveInWriting true .errorOfLawOrFact = true := by decide

end QuebecLaw.PublicProtector
