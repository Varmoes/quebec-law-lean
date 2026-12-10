namespace QuebecLaw.ResidentialGuarantee.Provisions001To030

/-- Verify that the archived version governs the contract and relevant event. -/
def archivedEditionApplies (verifiedApplicableVersion : Prop) : Prop := verifiedApplicableVersion

/-- Sections 1–2. A plan is approved when standards and approval requirements are met. -/
def approvedPlan (edition standardsMet boardApproved : Prop) : Prop :=
  edition ∧ standardsMet ∧ boardApproved

inductive BuildingClass where
  | singleFamily | nonCondominiumMultifamily | condominiumMultifamily

/-- In the condominium multifamily route, count stacked private portions, excluding parking/storage. -/
def qualifyingBuildingClass : BuildingClass → Nat → Prop
  | .singleFamily, _ => True
  | .nonCondominiumMultifamily, dwellings => 2 ≤ dwellings ∧ dwellings ≤ 5
  | .condominiumMultifamily, stacked => stacked ≤ 4

def guaranteeRegulationApplies (edition newMainlyResidential qualifyingBeneficiaryContract
    subsidizedEligibleNonprofitCooperativeOrBureau : Prop) (buildingClass : BuildingClass)
    (relevantUnitCount : Nat) : Prop :=
  edition ∧ newMainlyResidential ∧ qualifyingBeneficiaryContract ∧
    qualifyingBuildingClass buildingClass relevantUnitCount ∧
    ¬ subsidizedEligibleNonprofitCooperativeOrBureau

/-- Sections 3–7. Approval, continued compliance and contractor membership. -/
def planApprovalRequired (edition regulatedPlan : Prop) : Prop := edition ∧ regulatedPlan

def approvedPlanChangeAllowed (edition changeMeetsRegulatoryStandards : Prop) : Prop :=
  edition ∧ changeMeetsRegulatoryStandards

def planProvisionInvalid (edition irreconcilableWithRegulation : Prop) : Prop :=
  edition ∧ irreconcilableWithRegulation

def contractorMustJoinPlan (edition wishesToContractForCoveredNewResidentialBuildings : Prop) :
    Prop :=
  edition ∧ wishesToContractForCoveredNewResidentialBuildings

def guaranteeCoversContractorObligation (edition legalOrContractualObligation
    coveragePrescribedByDivision : Prop) : Prop :=
  edition ∧ legalOrContractualObligation ∧ coveragePrescribedByDivision

/-- Section 8. Acceptance includes readiness and recorded corrections, if applicable. -/
def buildingAcceptanceComplies (edition beneficiaryDeclaresAcceptance readyForIntendedUse
    indicatesOutstandingWorkOrCorrectionsIfAny : Prop) : Prop :=
  edition ∧ beneficiaryDeclaresAcceptance ∧ readyForIntendedUse ∧
    indicatesOutstandingWorkOrCorrectionsIfAny

inductive ContractClass where
  | sale | enterprise
  deriving DecidableEq

/-- Sections 9 and 26. The selected remedy is an alternative, not a cumulative recovery. -/
def preAcceptancePartialPaymentsCovered (edition qualifyingPreAcceptanceFailure
    noUnjustifiedProfit : Prop) (contract : ContractClass) : Prop :=
  edition ∧ qualifyingPreAcceptanceFailure ∧ (contract = .enterprise → noUnjustifiedProfit)

def preAcceptanceCompletionCovered (edition qualifyingPreAcceptanceFailure beneficiaryOwnsTitle
    noUnjustifiedProfit : Prop) (contract : ContractClass) : Prop :=
  edition ∧ qualifyingPreAcceptanceFailure ∧ noUnjustifiedProfit ∧
    (contract = .sale → beneficiaryOwnsTitle)

def preAcceptanceRelocationCovered (edition qualifyingPreAcceptanceFailure
    unableToAcceptOnAgreedDate partialPaymentsReimbursed enablesManagerCompletion : Prop) : Prop :=
  edition ∧ qualifyingPreAcceptanceFailure ∧ unableToAcceptOnAgreedDate ∧
    (¬ partialPaymentsReimbursed ∨ enablesManagerCompletion)

/-- Sections 10(1)–(2), 27(1)(a) and 27(2). Acceptance-day notice or up to day
three before moving in. -/
def earlyAcceptanceNoticeTimely (beneficiaryHasMovedIn : Prop) (daysAfterAcceptance : Nat) :
    Prop :=
  daysAfterAcceptance = 0 ∨ (¬ beneficiaryHasMovedIn ∧ daysAfterAcceptance ≤ 3)

/-- Section 27(1)(b). The building professional gives written notice about
completion work at acceptance of the common portions. -/
def commonPortionCompletionNoticeTimely
    (edition writtenNotice givenByBuildingProfessional atAcceptanceOfCommonPortions : Prop) : Prop :=
  edition ∧ writtenNotice ∧ givenByBuildingProfessional ∧ atAcceptanceOfCommonPortions

inductive NonApparentWording where
  | section10French | section10English | section27Both

/-- Section 10(3) is disjunctive in the archived English and conjunctive in French.
    Section 27(3) is conjunctive in both. This identifies textual routes, without resolving them. -/
def nonApparentTimingMatchesText (wording : NonApparentWording)
    (existedNonApparentAtAcceptance discoveredWithinOneYear : Prop) : Prop :=
  match wording with
  | .section10English => existedNonApparentAtAcceptance ∨ discoveredWithinOneYear
  | .section10French | .section27Both =>
      existedNonApparentAtAcceptance ∧ discoveredWithinOneYear

def latentDefectCovered (edition qualifyingFailureAfterAcceptance qualifyingLatentDefect
    timelyWrittenNoticeToContractorAndManager withinThreeYearsAfterAcceptance : Prop) :
    Prop :=
  edition ∧ qualifyingFailureAfterAcceptance ∧ qualifyingLatentDefect ∧
    withinThreeYearsAfterAcceptance ∧ timelyWrittenNoticeToContractorAndManager

def seriousDefectCovered (edition qualifyingFailureAfterAcceptance qualifyingArticle2118Defect
    timelyWrittenNoticeToContractorAndManager withinFiveYearsAfterRelevantEndOfWork : Prop) :
    Prop :=
  edition ∧ qualifyingFailureAfterAcceptance ∧ qualifyingArticle2118Defect ∧
    withinFiveYearsAfterRelevantEndOfWork ∧ timelyWrittenNoticeToContractorAndManager

/-- Section 11. Balance must be retained by the institution or paid into a qualifying trust. -/
def finalWorkBalanceHandledCompliantly (edition managerCompletesOrCorrectsWork
    keptByFinancialInstitution heldInAuthorizedTrustForFinalPayment : Prop) : Prop :=
  edition ∧ (managerCompletesOrCorrectsWork →
    keptByFinancialInstitution ∨ heldInAuthorizedTrustForFinalPayment)

/-- Section 12. Non-compliance exception applies to paragraphs 2 and 5 only. -/
def guaranteeExclusionApplies (edition categoryListed contractorFailedApplicablePracticeOrStandard :
    Prop) (paragraph : Nat) : Prop :=
  edition ∧ categoryListed ∧ ¬ ((paragraph = 2 ∨ paragraph = 5) ∧
    contractorFailedApplicablePracticeOrStandard)

/-- Sections 13–14. Dollar amounts for guarantee categories, excluding divided co-ownership. -/
def partialPaymentMaximumDollars : Nat := 50000

def aggregateRelocationMovingAndStorageMaximumDollars : Nat := 6000

def dailyRelocationMaximumDollars (occupants : Nat) : Nat :=
  match occupants with
  | 0 => 0
  | 1 => 95
  | 2 => 125
  | 3 => 160
  | _ => 190

def completionAndRepairMaximumDollars (contractAmountDollars dwellingUnits : Nat)
    (singleFamily : Bool) : Nat :=
  min contractAmountDollars (if singleFamily then 300000 else 200000 * dwellingUnits)

def waterSupplyDamagesMaximumDollars (actualDamagesDollars contractAmountDollars dwellingUnits : Nat)
    (singleFamily : Bool) : Nat :=
  min actualDamagesDollars (completionAndRepairMaximumDollars
    contractAmountDollars dwellingUnits singleFamily)

def waterSupplyCoverageEligible (edition contractOfEnterprise dutyIncludedInContract
    repairImpossible : Prop) : Prop :=
  edition ∧ contractOfEnterprise ∧ dutyIncludedInContract ∧ repairImpossible

/-- §§15–16. No beneficiary at completion, and subsequent purchasers. -/
def lateFirstAcceptanceEligible (edition noBeneficiaryAtEndOfWork : Prop)
    (monthsAfterEndOfWork : Nat) : Prop :=
  edition ∧ noBeneficiaryAtEndOfWork ∧ monthsAfterEndOfWork ≤ 24

def subsequentPurchaserBenefits (edition subsequentPurchaser guaranteeTermStillRunning : Prop) :
    Prop :=
  edition ∧ subsequentPurchaser ∧ guaranteeTermStillRunning

/-- Section 17. Joint inspection, prescribed checklist and agreed completion/correction period. -/
def preAcceptanceInspectionComplies (edition knownBeneficiary jointInspection
    managerChecklistAdaptedAndUsed outstandingWorkAndDefectsIdentified : Prop)
    (agreedCompletionMonths : Nat) : Prop :=
  edition ∧ (knownBeneficiary → jointInspection ∧ managerChecklistAdaptedAndUsed ∧
    outstandingWorkAndDefectsIdentified ∧ agreedCompletionMonths ≤ 6)

/-- Section 17.1. Relocation claim and copy, within six months of acceptance. -/
def preAcceptanceExpenseClaimComplies (edition writtenToContractor withVouchers managerCopied :
    Prop) (monthsAfterAcceptance : Nat) : Prop :=
  edition ∧ writtenToContractor ∧ withVouchers ∧ managerCopied ∧ monthsAfterAcceptance ≤ 6

/-- Section 18. Written defect notification and manager copy suspend prescription. -/
def defectNoticeSuspendsPrescription (edition writtenToContractor managerCopied : Prop) : Prop :=
  edition ∧ writtenToContractor ∧ managerCopied

def managerEscalationAvailable (edition dissatisfiedOrNoIntervention writtenToManager
    fileFeePaid : Prop) (daysSinceInitialNoticeSent : Nat) : Prop :=
  edition ∧ dissatisfiedOrNoIntervention ∧ writtenToManager ∧ fileFeePaid ∧
    15 ≤ daysSinceInitialNoticeSent

def fileOpeningFeeDollars : Nat := 100

def fileFeeRefundRequired (edition favourableInWholeOrPart partiesReachAgreement : Prop) : Prop :=
  edition ∧ (favourableInWholeOrPart ∨ partiesReachAgreement)

/-- Section 19. Measure from decision receipt or qualifying failed mediation advice. -/
def arbitrationTimely (edition receivedApplicableDecisionOrAdviceByRegisteredMail : Prop)
    (daysAfterReceipt : Nat) : Prop :=
  edition ∧ receivedApplicableDecisionOrAdviceByRegisteredMail ∧ daysAfterReceipt ≤ 30

/-- Section 19.1. The representations rule is distinct from the failed-obligation rule. -/
def delayCannotBeSetUpAgainstBeneficiary (edition contractorOrManagerFailedListedObligation
    failureShownToHaveNoEffect periodExpiredForMoreThanOneYear causedByTheirRepresentations :
    Prop) : Prop :=
  edition ∧ (causedByTheirRepresentations ∨ (contractorOrManagerFailedListedObligation ∧
    ¬ failureShownToHaveNoEffect ∧ ¬ periodExpiredForMoreThanOneYear))

/-- Sections 20–23. Arbitration decision, fees and expense allocation. -/
def arbitralDecisionImmediatelyBinds (edition decisionRendered : Prop) : Prop :=
  edition ∧ decisionRendered

inductive ArbitrationFeeAllocation where
  | splitManagerContractor | managerPays | arbitratorSplits
  deriving DecidableEq

def arbitrationFeeAllocation (contractorIsPlaintiff beneficiaryWonAnyElement : Bool) :
    ArbitrationFeeAllocation :=
  if contractorIsPlaintiff then .splitManagerContractor
  else if beneficiaryWonAnyElement then .managerPays
  else .arbitratorSplits

def plaintiffExpertReportFeesReimbursable (edition plaintiffWonInWholeOrPart
    reasonableFeesForRelevantReport : Prop) : Prop :=
  edition ∧ plaintiffWonInWholeOrPart ∧ reasonableFeesForRelevantReport

def partiesBearOwnArbitrationExpenses (edition feeIsPartyExpenseApartFromSpecialAllocations :
    Prop) : Prop :=
  edition ∧ feeIsPartyExpenseApartFromSpecialAllocations

/-- Section 24. Statutory subrogation extends only up to payment. -/
def subrogationMaximumDollars (paidByManager : Nat) : Nat := paidByManager

/-- Sections 25–25.1. Professional acceptance and deemed acceptance of common portions. -/
def commonPortionAcceptanceComplies (edition professionalChosenBySyndicate
    contractorNoticeReceivedAfterSyndicateIndependent professionalDeclaredEndCopySentToAll :
    Prop) : Prop :=
  edition ∧ professionalChosenBySyndicate ∧
    contractorNoticeReceivedAfterSyndicateIndependent ∧ professionalDeclaredEndCopySentToAll

def commonPortionsDeemedAccepted (edition workCompleted syndicateFormedAndIndependent
    statutoryNoticeAfterIndependence syndicateDidNotAcceptWithoutReason : Prop)
    (monthsSinceTheSyndicateReceivedNotice : Nat) : Prop :=
  edition ∧ workCompleted ∧ syndicateFormedAndIndependent ∧ statutoryNoticeAfterIndependence ∧
    syndicateDidNotAcceptWithoutReason ∧ 6 ≤ monthsSinceTheSyndicateReceivedNotice

/-- Section 27(1). Private and common completion notices have different actors and timing. -/
def condominiumCompletionNoticeComplies (edition commonPortion written
    noticeByBuildingProfessionalAtAcceptance noticeByBeneficiary timelyPrivateNotice : Prop) :
    Prop :=
  edition ∧ written ∧ ((commonPortion ∧ noticeByBuildingProfessionalAtAcceptance) ∨
    (¬ commonPortion ∧ noticeByBeneficiary ∧ timelyPrivateNotice))

end QuebecLaw.ResidentialGuarantee.Provisions001To030
