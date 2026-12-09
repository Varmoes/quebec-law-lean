import QuebecLaw.CivilProcedure.CostsRevocationAndAppeal

namespace QuebecLaw.CivilProcedure

example : article338CorrectionPermitted .obviousInadvertenceOmittingRuling (.ownInitiative false) =
    false := rfl
example : article338CorrectionPermitted .writingCalculationOrOtherClericalError (.partyRequest true) =
    true := rfl
example : article338CourtMaySubstitute true = true := rfl
example : article338AppealAndExecutionPeriodsRestart false = false := rfl
example : article339CostCategoryCovered (.takingAndTranscribingFiledTestimony false) = false := rfl
example : article339ExpertCostCovered (.trialAttendance false) = false := rfl
example : article339HearingCostExemptionAvailable true true = false := rfl
example : article339HearingCostsSuspended true = true := rfl
example : article339ExemptionDecisionAppealable = false := rfl
example : article339CourtMayRevisitExemption true = true := rfl
example : article340CostAllocation false .family = .eachPartyBearsOwn := rfl
example : article340CourtDeterminesRepresentationCosts true = true := rfl
example : article340JointApplicationCostsEqual true true = false := rfl
example : article341CourtMayShiftCostsToSuccessfulParty .proportionalityBreach = true := rfl
example : article342CompensationAvailable true true true false =
    some .timeSpentAndWorkByUnrepresentedParty := rfl
example : article342FamilyHistoryRequired true = true := rfl
example : article343InterestTerms 5 10 = (5, 10) := rfl
example : article343PayableToAwardRecipient true = true := rfl
example : article343DebtorsSolidarilyLiable 2 = true := rfl
example : article344BillPreparedAndNotified false true = false := rfl
example : article344OppositionTimely 10 = true := rfl
example : article344TaxationOnOpposition true true = some .appellateClerk := rfl
example : article344ClerkMayRequireProofCostsIncurred true = true := rfl
example : article344MayRequestHomologation true = true := rfl
example : article344ReviewTimely 11 = false := rfl
example : article344BailiffReviewTimely false 9 = false := rfl
example : article344ProvisionalExecutionRulesApply true = true := rfl
example : article345MayRevoke true true (.newEvidence true false) = false := rfl
example : article345MayRevoke true true .noValidDefenceForProtectedPerson = true := rfl
example : article346DefaultRevocationApplicationAvailable true true false = false := rfl
example : article346ApplicationContentsCompliant true = true := rfl
example : article347TriggerQualifies true .awarenessOfJudgmentEvidenceOrFact = false := rfl
example : article347ApplicationTimely true 30 30 false = true := rfl
example : article347ApplicationTimely true 30 30 true = false := rfl
example : article348RestorationStayAndNewProtocol true = true := rfl
example : article348SimultaneousDecisionAvailable false = false := rfl
example : article349UncalledPersonMayApply true true true = false := rfl
example : article349CommencementAndTimingCompliant true true false = true := rfl
example : article349ServiceCompliant false true false = false := rfl
example : article350CourtStayPermitted true false true = true := rfl
example : article350ExecutingBailiffMustImmediatelyStay true true = false := rfl
example : article351RightToAppeal true true true false false = false := rfl
example : article351RightToAppeal false false false true true = true := rfl
example : article352AppealInitiated true false = false := rfl
example : article353NoticeCompliant ⟨true, true, true, true, true, false⟩ = false := rfl
example : article353CertificateTimely (some .certifiesNoneNeeded) 45 = true := rfl
example : article353CertificateTimely (some .certifiesNoneNeeded) 46 = false := rfl
example : article354FirstInstanceNotificationCompliant true false = false := rfl
example : article354RecordTransferCompliant true true true false true = false := rfl

end QuebecLaw.CivilProcedure
