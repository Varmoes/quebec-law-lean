namespace QuebecLaw.MunicipalCommission.Provisions051To100

/-- C-35, s. 24.13. -/
def governmentMayPrescribeEquipmentMeasure
    (noSection24point11Agreement coveredManagementFinanceOrRevenueSubject : Prop) : Prop :=
  noSection24point11Agreement ∧ coveredManagementFinanceOrRevenueSubject

/-- C-35, s. 24.14. -/
def equipmentOrderCommencementDay
    (gazettePublicationDay : Nat) (specifiedLaterDay : Option Nat) : Nat :=
  specifiedLaterDay.elim gazettePublicationDay (max gazettePublicationDay)

/-- C-35, s. 24.15. -/
def ministerMayRequestNewEquipmentStudy
    (newCircumstancesJustify equipmentIdentifiedByMinister : Prop) : Prop :=
  newCircumstancesJustify ∧ equipmentIdentifiedByMinister

/-- C-35, s. 24.16. -/
def supralocalDivisionOrdinarilyExtends (infrastructure service activity : Prop) : Prop :=
  infrastructure ∨ service ∨ activity

/-- C-35, s. 24.16.1. -/
def supralocalDivisionExcludedByDesignation
    (inMontrealScheduleV designatedMetropolitan designatedSupralocalUnderMunicipalCode : Prop) : Prop :=
  inMontrealScheduleV ∨ designatedMetropolitan ∨ designatedSupralocalUnderMunicipalCode

/-- C-35, s. 38. -/
def municipalityOrFabriquePossibleDefault
    (loanPaymentMissed generallyCeasedPayingCurrentDebts finalMoneyJudgmentUnpaid : Prop) (daysAfterExecutableOrExtension : Nat) : Prop :=
  loanPaymentMissed ∨ generallyCeasedPayingCurrentDebts ∨ (finalMoneyJudgmentUnpaid ∧
    30 < daysAfterExecutableOrExtension)

/-- C-35, s. 39. -/
def defaultApplicationBishopConsentSatisfied
    (applicantIsCommission entityIsFabrique diocesanBishopWrittenAuthorization : Prop) : Prop :=
  applicantIsCommission ∧ (entityIsFabrique → diocesanBishopWrittenAuthorization)

/-- C-35, s. 40. -/
def defaultApplicationNoticeSatisfied
    (daysBeforePresentation : Nat) (entityNotified gazettePublication fourRequiredNewspaperPublications : Prop) : Prop :=
  8 ≤ daysBeforePresentation ∧
    entityNotified ∧ gazettePublication ∧ fourRequiredNewspaperPublications

/-- C-35, s. 41. -/
def courtDefaultDeclarationRequired (onApplication evidenceSufficient : Prop) : Prop :=
  onApplication ∧ evidenceSufficient

/-- C-35, s. 42. -/
def defaultProceedingCostsFixedByRenderingJudge (judgeRendersJudgment : Prop) : Prop :=
  judgeRendersJudgment

/-- C-35, s. 43. -/
def defaultCommissionControlApplies (defaultJudgmentInEffect endedByCommission : Prop) : Prop :=
  defaultJudgmentInEffect ∧ ¬ endedByCommission

/-- C-35, s. 44. -/
def defaultProceedingRequiresCommissionAuthorization
    (underSection43Control coveredProceedingAgainstEntity : Prop) : Prop :=
  underSection43Control ∧ coveredProceedingAgainstEntity

/-- C-35, s. 45. -/
def investigationControlOrdinaryPeriodContinues
    (governmentOrdersControl noOtherTerminationOrExtension : Prop) (daysAfterReport : Nat) : Prop :=
  governmentOrdersControl ∧ noOtherTerminationOrExtension ∧ daysAfterReport < 30

/-- C-35, s. 46. -/
def governanceParalysisControlResolutionGate
    (canValidlySit unableToAdminister commissionFindsPublicInterest majoritySupports presidentSupports courtConfirms : Prop) (daysUnable : Nat) : Prop :=
  canValidlySit ∧
    unableToAdminister ∧ commissionFindsPublicInterest ∧ majoritySupports ∧ presidentSupports ∧ courtConfirms ∧ 30 < daysUnable

/-- C-35, s. 46.1. -/
def governmentControlNoticeDutiesSatisfied
    (gazettePublishesControlAndDate gazettePublishesCessationWhenApplicable : Prop) : Prop :=
  gazettePublishesControlAndDate ∧ gazettePublishesCessationWhenApplicable

/-- C-35, s. 46.2. -/
def ministerLimitedControlAvailable
    (commissionRecommendation statutoryVerificationHeld : Prop) : Prop :=
  commissionRecommendation ∨ statutoryVerificationHeld

/-- C-35, s. 47. -/
def ordinaryDefaultProvisionsApplyToControl
    (municipalityPlacedUnderControl placementUnder46point2 : Prop) : Prop :=
  municipalityPlacedUnderControl ∧ ¬ placementUnder46point2

/-- C-35, s. 48. -/
def defaultMunicipalWorkContractIneffective
    (municipalityInDefault municipalWorkContract priorCommissionApproval : Prop) : Prop :=
  municipalityInDefault ∧ municipalWorkContract ∧ ¬ priorCommissionApproval

/-- C-35, s. 49. -/
def fabriqueMeetingDecisionApprovalGate
    (fabriqueInDefault coveredMeetingDecision commissionApproved : Prop) : Prop :=
  (fabriqueInDefault ∧ coveredMeetingDecision) → commissionApproved

/-- C-35, s. 50. -/
def commissionMayExerciseDefaultMunicipalityPurchaseRight
    (municipalityInDefault immovableWithinMunicipalTerritory existingPurchaseRight : Prop) : Prop :=
  municipalityInDefault ∧ immovableWithinMunicipalTerritory ∧ existingPurchaseRight

/-- C-35, s. 51. -/
def defaultOfficerPersonalLiabilityGround
    (coveredOfficerOrCouncillor entityInDefault unauthorizedPaymentOrExpense fundsDivertedFromPurpose : Prop) : Prop :=
  coveredOfficerOrCouncillor ∧
    entityInDefault ∧ (unauthorizedPaymentOrExpense ∨ fundsDivertedFromPurpose)

/-- C-35, s. 52. -/
def commissionInjunctionRequestAvailable (workOrUndertaking requiresApproval approved : Prop) : Prop :=
  workOrUndertaking ∧ requiresApproval ∧ ¬ approved

/-- C-35, s. 53. -/
def commissionMayBringDefaultEntitySuit
    (entityInDefault commissionFindsSuitUsefulOrNecessaryInEntityInterest : Prop) : Prop :=
  entityInDefault ∧ commissionFindsSuitUsefulOrNecessaryInEntityInterest

/-- C-35, s. 54. -/
def reorganizationCreditorObjectionReachesThreshold (objectingDebt totalAffectedDebt : Nat) : Prop :=
  0 < totalAffectedDebt ∧
    objectingDebt ≤ totalAffectedDebt ∧ totalAffectedDebt ≤ 3 * objectingDebt

/-- C-35, s. 55. -/
def municipalTaxArrearsConsolidationPaymentScheduleSatisfied
    (municipalityInDefault adoptedResolution equalConsecutiveInstalments timesFixedByResolution : Prop) : Prop :=
  municipalityInDefault ∧ adoptedResolution ∧ equalConsecutiveInstalments ∧ timesFixedByResolution

/-- C-35, s. 56. -/
def fabriqueReorganizationAssessmentEffective
    (commissionRatifiedPlan commissionApprovedAssessment diocesanBishopApprovedAssessment : Prop) : Prop :=
  commissionRatifiedPlan ∧ commissionApprovedAssessment ∧ diocesanBishopApprovedAssessment

/-- C-35, s. 57. -/
def reservedCouncilDecisionDisallowanceTimely
    (commissionReservedPower : Prop) (daysAfterReceivingCertifiedMinutes : Nat) : Prop :=
  commissionReservedPower ∧ daysAfterReceivingCertifiedMinutes ≤ 30

/-- C-35, s. 58. -/
def fabriqueSpendingOnBishopOrderRequiresApproval
    (fabriqueInDefault bishopOrderWouldInvolveExpenditure : Prop) : Prop :=
  fabriqueInDefault ∧ bishopOrderWouldInvolveExpenditure

/-- C-35, s. 59. -/
def fabriqueDefaultMayCeaseByCommissionDecision
    (requestFromBishopOfHeadOfficeDiocese commissionDeterminesCessation : Prop) : Prop :=
  requestFromBishopOfHeadOfficeDiocese ∧ commissionDeterminesCessation

/-- C-35, s. 60. -/
def commissionDelegationGate
    (coveredPower ministerApprovedDelegation ministerApprovedDelegateChoice : Prop) : Prop :=
  coveredPower ∧ ministerApprovedDelegation ∧ ministerApprovedDelegateChoice

/-- C-35, s. 61. -/
def defaultMunicipalityImmovableSaleEligible
    (municipalityInDefault commissionDesignatedImmovable taxesDueBeforeNoticeCutoff unpaidAtSale : Prop) : Prop :=
  municipalityInDefault ∧
    commissionDesignatedImmovable ∧ taxesDueBeforeNoticeCutoff ∧ unpaidAtSale

/-- C-35, s. 62. -/
def defaultMunicipalitySaleFormSatisfied (publicAuction heldAtPlaceSpecifiedInOrder : Prop) : Prop :=
  publicAuction ∧ heldAtPlaceSpecifiedInOrder

/-- C-35, s. 63. -/
def defaultMunicipalitySaleNoticeTimely (daysAfterOrder : Nat) : Prop :=
  daysAfterOrder ≤ 30

/-- C-35, s. 64. -/
def defaultMunicipalitySaleAfterWaitingPeriod (daysAfterSecondPublication : Nat) : Prop :=
  15 < daysAfterSecondPublication

/-- C-35, s. 65. -/
def schoolTaxSaleNoticeSatisfied
    (daysSinceFirstPublication : Nat) (registeredMail eachCompetentSchoolBodyNotified : Prop) : Prop :=
  daysSinceFirstPublication ≤ 6 ∧ registeredMail ∧ eachCompetentSchoolBodyNotified

/-- C-35, s. 66. -/
def parishTrusteeSaleNoticeRequired
    (advertisedImmovable subjectToCoveredEcclesiasticalAssessment : Prop) : Prop :=
  advertisedImmovable ∧ subjectToCoveredEcclesiasticalAssessment

end QuebecLaw.MunicipalCommission.Provisions051To100
