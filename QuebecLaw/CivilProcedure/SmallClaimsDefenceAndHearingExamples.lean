import QuebecLaw.CivilProcedure.SmallClaimsDefenceAndHearing

namespace QuebecLaw.CivilProcedure

example : article547ResponseComplete (.payClaimAndCostsDirectly false) = false := rfl
example : article547DefenceOptionAvailable true (.forcedIntervention true false) = false := rfl
example : article548ClerkClosesRecord true = true := rfl
example : article548ClerkHomologatesSettlement true false = false := rfl
example : article548ReferralNoticeCompliant true false = false := rfl
example : article548ReferralSubmittedOnRecord false true = false := rfl
example : article548ClerkSendsRecordToCompetentCourt true = true := rfl
example : article548ClerkMustNotifyTender true = true := rfl
example : article549DefenceExhibitsTimely 10 = true := rfl
example : article549OriginalsMayBeProducedAtTrial true = true := rfl
example : article549ClerkNotifiesDefenceAndExhibitList true = true := rfl
example : article549GroundsDirectionRequired false = true := rfl
example : article549DefaultAfterDirection true false = true := rfl
example : article550CounterclaimValueAndSourceCompliant true 15000 50 = true := rfl
example : article550CounterclaimValueAndSourceCompliant true 15001 0 = false := rfl
example : article550ContractRemedyAvailable true = true := rfl
example : article550ExhibitsTimely 11 = false := rfl
example : article550ReviewOnRecordTimely true 15 = true := rfl
example : article551InterventionRequestCompliant true 10 = true := rfl
example : article551ClerkDutiesCompliant ⟨true, true, true, false⟩ = false := rfl
example : article552SpecialClerkDefaultRoute true false = some .applicationAndRecordExhibits := rfl
example : article553TransferRequestAvailable false true true true true = true := rfl
example : article553PlaintiffReviewTimely true 16 = false := rfl
example : article553ClerkTransfersRecord true true false = false := rfl
example : article554HearingNoticeTimingAndRecipientsCompliant true true false true = false := rfl
example : article554NoticeContentsCompliant ⟨true, true, true, true, true, false⟩ = false := rfl
example : article554WitnessSummonsCompliant true false = false := rfl
example : article554MaySeekInstructions true = true := rfl
example : article555ClerkNotifiesOtherParty true 30 = true := rfl
example : article555OtherPartyMayRequestAffiant true 14 = false := rfl
example : article556PartiesDutyCompliant true = true := rfl
example : article556ClerkInformsParties true true = true := rfl
example : article556ClerkMustSubmitToMediation true false = false := rfl
example : article556MediatorMustFileReport true = true := rfl
example : article556SettlementFilingCompliant false true = true := rfl
example : article556SettlementEquivalentToJudgment false = false := rfl
example : article556ClerkMustOfferFreeCertifiedArbitration true true true = true := rfl
example : article556AwardDutiesCompliant true true false = false := rfl
example : article557ScheduleCompliant true = true := rfl
example : article557CourtMaySitElsewhere = true := rfl
example : article557ClerkMayPostpone true false true = false := rfl
example : article557PostponementProcedureCompliant true true false = false := rfl
example : article557CourtRouteForFurtherRequest true = true := rfl
example : article557CostsReviewAvailable true true = true := rfl
example : article558CourtMayStay true true true true = false := rfl
example : article558StayMaintainedAbsentRevision true = false := rfl
example : article558CourtMayRevise true = true := rfl
example : article559OptionsAtHearing true = [.postpone, .decideOnEvidenceOffered] := rfl
example : article560HearingConductCompliant ⟨true, true, true, false, true⟩ = false := rfl
example : article560CourtMayRaisePrescription false = false := rfl
example : article560MayDefendAndProposeApplicablePaymentTerms true = true := rfl
example : article560EvidenceMayBeAccepted .lateDocument = true := rfl
example : article561SettlementEquivalentToJudgment true true true false = false := rfl
example : article561_1JudgmentOnRecordAvailable true true 15000 = true := rfl
example : article561_1JudgmentOnRecordAvailable true true 15001 = false := rfl
example : article562ClerkJudgmentNoticeCompliant true true false = false := rfl
example : article562MayIssueCertifiedCopy true = true := rfl

end QuebecLaw.CivilProcedure
