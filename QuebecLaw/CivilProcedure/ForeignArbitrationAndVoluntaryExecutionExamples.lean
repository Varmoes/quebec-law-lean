import QuebecLaw.CivilProcedure.ForeignArbitrationAndVoluntaryExecution

namespace QuebecLaw.CivilProcedure

example : article651ApplicableRules (some "chosen") "fallback" = "chosen" := rfl
example : article652ForeignAwardOrMeasureRecognitionAvailable true true false = false := rfl
example : article652ApplicationDocumentsCompliant ⟨true, true, true, true, false⟩ = false := rfl
example : article652MayConsiderNewYorkConvention true = true := rfl
example : article653CourtMayReviewMerits = false := rfl
example : article653ValidityLaw none "place" = "place" := rfl
example : article653OppositionEffect true (.awardBeyondScope true) =
    some .irregularProvisionOnlyExcluded := rfl
example : article653MayDenyProvisionalOrSafeguardMeasure (.incompatibleWithCourtPowers true) =
    false := rfl
example : article654MayStayRecognitionDecision true = true := rfl
example : article654MayRequireOpposingPartySuretyship true false = false := rfl
example : article655MayRequireMeasureApplicantsSuretyship true true = true := rfl
example : article656VoluntaryExecutionCompliant .surrenderProperty true = true := rfl
example : article656ForcedExecutionAvailable true true .titleIIBookVI 29 = false := rfl
example : article656ForcedExecutionAvailable true true .titleIIBookVI 30 = true := rfl
example : article656ForcedExecutionAvailable true true .specifiedDefaultJudgment 10 = true := rfl
example : article656MayExecuteBeforeFinality true = true := rfl
example : article657CourtMayIssueFacilitatingOrder false true = false := rfl
example : article658BailiffExecutionCompliant false = false := rfl
example : article658MaySeekInstruction true true = true := rfl
example : article659ProcedureCompliant true true true false = false := rfl
example : article659DistrictAvailable (.placeOfExecution true) = true := rfl
example : article659CourtForMultipleJudgments true true = .superiorCourt := rfl
example : article660ProvisionallyExecutableAsOfRight (.legalCosts 1790001) = .costsPortion 1500000 :=
  rfl
example : article660ProvisionallyExecutableAsOfRight .supportCustodyOrParentalAuthority = .whole :=
  rfl
example : article660JudgeMayStay false = false := rfl
example : article660AppealJudgeMayLift true = true := rfl
example : article661ProvisionalOrderAvailable true true false = false := rfl
example : (Article661InitialOrderExtent.partOfJudgment, true) ∈ article661InitialOrderOptions true :=
  by decide
example : article661AppellateOrderAvailable (.requireSuretyship true) = true := rfl
example : article662MoneyJudgmentVoluntarilyExecuted true false = false := rfl
example : article663InstalmentAgreementCompliant true true true false true = false := rfl
example : article663MustFileInRecord .noticeOfLossOfTerm = true := rfl
example : article663DebtorMayWaive true = true := rfl
example : article663AgreementEndsWithoutNotice true = true := rfl
example : article664DeclarationCompliant ⟨true, true, true, false⟩ = false := rfl
example : article664UndertakingCompliant true true true 299 300 = false := rfl
example : article664ChangeTimely 10 = true := rfl
example : article664InformationUpdatedAnnually false = false := rfl
example : Article665Protection.creditorPrescriptionSuspended ∈ article665Protections true := by decide
example : article665CurePeriodOpen 30 = true := rfl
example : article665ExtensionAvailable true 31 = false := rfl
example : article665BenefitLost true false = false := rfl
example : article665WaiverEffective true = true := rfl
example : article665ClerkMustInformCreditorsAndApplicableBailiff true = true := rfl
example : article666ClerkDutiesCompliant ⟨true, true, false⟩ = false := rfl
example : article666DeemedSwornClaimCompliant 31 true = false := rfl
example : article666InterestDeemedNotificationDate 12 = 12 := rfl
example : article666EntitlementLimitedToDeclaredAmount true false = true := rfl
example : article667MayContest true 15 = true := rfl
example : article667NotificationCompliant false = false := rfl
example : article668DistributionAndCostsCompliant true false = false := rfl

end QuebecLaw.CivilProcedure
