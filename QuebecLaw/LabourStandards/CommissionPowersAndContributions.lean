namespace QuebecLaw.LabourStandards

inductive TribunalFundProceeding where
  | chapterFourDivisionVIII_2
  | chapterFiveDivisionsI_1ThroughIII

def section28_1CommissionContributesFor (_proceeding : TribunalFundProceeding)
    (tribunalIncurredRelatedExpenses : Bool) : Bool :=
  tribunalIncurredRelatedExpenses

def section28_1ContributionTermsAuthorized
    (governmentDeterminedAmountAndTerms ministerConsultedCommission : Bool) : Bool :=
  governmentDeterminedAmountAndTerms && ministerConsultedCommission

inductive CommissionRegulationSubject where
  | committees
  | employerRecords
  | clothingIndustryReports
  | section112PaymentRequirements
  | contributionRates

def section29RegulationSubjectRecognized (_subject : CommissionRegulationSubject) : Bool := true

def section29_7ContributionRateWithinLimit (numerator denominator : Nat) : Bool :=
  decide (0 < denominator ∧ 100 * numerator ≤ denominator)

def section29_3_1ClothingReportRequirementAvailable
    (indicatedClothingEmployer wouldBeCoveredByListedDecreeHadItNotExpired : Bool) : Bool :=
  indicatedClothingEmployer && wouldBeCoveredByListedDecreeHadItNotExpired

def section32TransmissionAndApprovalRequired : CommissionRegulationSubject → Bool
  | .committees => false
  | _ => true

def section35GovernmentMayApprove (subject : CommissionRegulationSubject)
    (_withAmendment : Bool) : Bool :=
  section32TransmissionAndApprovalRequired subject

inductive CommissionLabourStandardsPower where
  | ascertainWages
  | establishForms
  | issueEmploymentCertificateOnEmployerRefusalOrNeglect
  | collectAndRemitAmountsOwing
  | acceptPartialPaymentWithRequiredConsent
  | payAmountsDueWithinStatutoryCeiling
  | sueForAmountsDue
  | interveneInEmployerInsolvency
  | interveneInLabourStandardsProceeding (excludedChapterIII_1 : Bool)
  | authorizeOtherWagePaymentMode
  | authorizeHoursStaggeringUnderSection53
  | prepareAndDisseminateInformation
  | requireEmployerDissemination
  | specifyEmployerDisseminationMethodIfNecessary
  | sendForeignEnforcementRequest
  | makeAgreementUnderApplicableLegislation
  | supportInformationAwarenessOrTrainingInitiatives

def section39CommissionPowerRecognized : CommissionLabourStandardsPower → Bool
  | .interveneInLabourStandardsProceeding excluded => !excluded
  | _ => true

inductive PartialWagePaymentConsent where
  | individual (consented : Bool)
  | group (consenting totalClaimants : Nat)

def section39_5PartialPaymentConsentSufficient : PartialWagePaymentConsent → Bool
  | .individual consented => consented
  | .group consenting total => decide (consenting ≤ total ∧ total < 2 * consenting)

def section39_6CommissionPaymentCeiling (amountConsideredDue minimumWageWithApplicableIncreases :
    Nat) : Nat :=
  min amountConsideredDue minimumWageWithApplicableIncreases

def section39_8CommissionRecoverySuitAvailable
    (amountDueUnderActOrRegulation _employeeObjectsOrWaives _employeeAssignedDebt : Bool) : Bool :=
  amountDueUnderActOrRegulation

structure IncomingLabourStandardsDecision where
  outsideQuebecUnderSimilarObjectives : Bool
  issuingStateRecognizedByOrderOnProperRecommendationsForSimilarityAndReciprocity : Bool
  requestFromCompetentAuthority : Bool
  certifiedDecisionCopy : Bool
  certificateOfNoOrdinaryRedressAndFinalityOrEnforceability : Bool
  requiredQuebecContactInformationForEmployerAndOtherDebtors : Bool
  ordersPaymentOfMoney : Bool
  commissionConsidersConsistentWithPublicOrder : Bool

def section39_0_0_1CommissionMustEnsureEnforcement (facts : IncomingLabourStandardsDecision) :
    Bool :=
  facts.outsideQuebecUnderSimilarObjectives &&
    facts.issuingStateRecognizedByOrderOnProperRecommendationsForSimilarityAndReciprocity &&
    facts.requestFromCompetentAuthority && facts.certifiedDecisionCopy &&
    facts.certificateOfNoOrdinaryRedressAndFinalityOrEnforceability &&
    facts.requiredQuebecContactInformationForEmployerAndOtherDebtors &&
    facts.ordersPaymentOfMoney && facts.commissionConsidersConsistentWithPublicOrder

def section39_0_0_2SuperiorCourtJudgmentEffectFrom
    (qualifyingRequest filedCertifiedCopyAndCertificateInProperDistrict : Bool)
    (filingDay : Nat) : Option Nat :=
  if qualifyingRequest && filedCertifiedCopyAndCertificateInProperDistrict then some filingDay
  else none

inductive LabourStandardsEnforcementOppositionGround where
  | codeOfCivilProcedure
  | civilCodeArticle3155Paragraph (number : Nat)

def section39_0_0_3OppositionAvailable (employerOrOtherAffectedDebtor procedureCodeFollowed : Bool)
    (ground : LabourStandardsEnforcementOppositionGround) : Bool :=
  employerOrOtherAffectedDebtor && procedureCodeFollowed &&
    match ground with
    | .codeOfCivilProcedure => true
    | .civilCodeArticle3155Paragraph number => decide (1 ≤ number ∧ number ≤ 5)

structure AdvisoryCommitteeRepresentation where
  nonunionizedEmployees : Bool
  unionizedEmployees : Bool
  bigBusinessEmployers : Bool
  smallAndMediumBusinessEmployers : Bool
  cooperativeEmployers : Bool
  women : Bool
  youngPeople : Bool
  families : Bool
  culturalCommunities : Bool

def section39_0_0_4AdvisoryCommitteeRequirements
    (createdByPublishedMinisterialOrder membershipCountMatchesOrder representativeBodiesConsulted :
      Bool) (representation : AdvisoryCommitteeRepresentation) : Bool :=
  createdByPublishedMinisterialOrder && membershipCountMatchesOrder &&
    representativeBodiesConsulted && representation.nonunionizedEmployees &&
    representation.unionizedEmployees && representation.bigBusinessEmployers &&
    representation.smallAndMediumBusinessEmployers && representation.cooperativeEmployers &&
    representation.women && representation.youngPeople && representation.families &&
    representation.culturalCommunities

def section39_0_0_4OpinionWithinMandate
    (matterSubmittedByMinisterOrCommission concernsCarryingOutAct : Bool) : Bool :=
  matterSubmittedByMinisterOrCommission && concernsCarryingOutAct

def section39_0_0_5CommitteeAdministrationComplies
    (responsibleViceChairCalledAndChaired commissionProvidesSecretariat
      designatedSecretaryPreparesAndKeepsMinutesAndOpinions : Bool) : Bool :=
  responsibleViceChairCalledAndChaired && commissionProvidesSecretariat &&
    designatedSecretaryPreparesAndKeepsMinutesAndOpinions

def section39_0_0_6MemberRemunerationAllowed (ministerialOrderConditionsAndExtentMet : Bool) : Bool :=
  ministerialOrderConditionsAndExtentMet

def section39_0_0_6MemberExpensesReimbursable
    (incurredInFunctions ministerialOrderConditionsAndExtentMet : Bool) : Bool :=
  incurredInFunctions && ministerialOrderConditionsAndExtentMet

inductive LabourStandardsAdvisoryOpinionTopic where
  | intendedRegulation
  | proposedImplementationTools
  | identifiedApplicationProblems
  | otherMatterSelectedByCommissionOrMinister

def section39_0_0_7OpinionMustBeSought (_topic : LabourStandardsAdvisoryOpinionTopic) : Bool := true

def section39_0_0_7OpinionBindsCommission : Bool := false

inductive ContributionEmployerKind where
  | fabrique
  | trusteesCorporationForErectingChurches
  | charityDirectlyAndGratuitouslyAssistingPeopleInNeed
  | religiousInstitution
  | internationalGovernmentalOrganizationWithHeadOfficeInQuebec
  | other
  deriving DecidableEq

def section39_0_1EmployerSubjectToContribution (kind : ContributionEmployerKind)
    (paysRemunerationSubjectToContribution : Bool) : Bool :=
  paysRemunerationSubjectToContribution && decide (kind = .other)

def section39_0_1Remuneration (employeeUnderTaxationAct : Bool)
    (taxationActBaseWages otherWages noticeIndemnity terminationAmounts : Nat) : Nat :=
  (if employeeUnderTaxationAct then taxationActBaseWages else otherWages) +
    noticeIndemnity + terminationAmounts

inductive ContributionRemunerationExcludedCategory where
  | constructionIndustryAct
  | domestic
  | exclusiveInDwellingCareAndRelatedDuties (workProcuresProfitForEmployer : Bool)
  | decreeRemunerationSubjectToParityCommitteeLevy
  | employeeWhollyExemptUnderSection3

def section39_0_1RemunerationFullyExcluded : ContributionRemunerationExcludedCategory → Bool
  | .exclusiveInDwellingCareAndRelatedDuties forProfit => !forProfit
  | _ => true

inductive ContributionProportionalHealthRemunerationExclusion where
  | creeHealthAndSocialServicesAct
  | healthSystemGovernanceAct
  | inuitAndNaskapiHealthAndSocialServicesAct

def section39_0_1HealthExclusionWithinProportion
    (_basis : ContributionProportionalHealthRemunerationExclusion)
    (exclusion remuneration publicFundsNumerator publicFundsDenominator : Nat) : Bool :=
  decide (0 < publicFundsDenominator ∧ publicFundsNumerator ≤ publicFundsDenominator ∧
    exclusion * publicFundsDenominator = remuneration * publicFundsNumerator)

def section39_0_1HeavyEquipmentExclusionAmount
    (earnedWithQualifyingEquipmentFurnishedAtEmployeesExpense : Bool)
    (remunerationInEvenlyDivisibleUnits : Nat) : Nat :=
  if earnedWithQualifyingEquipmentFurnishedAtEmployeesExpense then remunerationInEvenlyDivisibleUnits / 2
  else 0

/-- The caller supplies the applicable annual remuneration basis, including
the paragraph 6 adjustment when that paragraph applies. -/
def section39_0_1AnnualExcessExcluded (applicableAnnualRemuneration maximumYearlyInsurableEarnings :
    Nat) : Nat :=
  applicableAnnualRemuneration - maximumYearlyInsurableEarnings

inductive ContributionPaymentAction where
  | pay
  | allocate
  | grant
  | award

def section39_0_1PaymentReferenceIncludes (_action : ContributionPaymentAction) : Bool := true

inductive ContributionReportingPattern where
  | quebecOnly
  | outsideOnly
  | bothDuringRegularPeriod (mainlyOutside : Bool)
  | ordinarilyBothForOtherRemuneration
  | notRequiredAtEmployerEstablishment (paysFromQuebec orReasonablyAttributedToQuebec : Bool)

def section39_0_1EmployeeWorksInQuebec : ContributionReportingPattern → Bool
  | .quebecOnly | .ordinarilyBothForOtherRemuneration => true
  | .outsideOnly => false
  | .bothDuringRegularPeriod mainlyOutside => !mainlyOutside
  | .notRequiredAtEmployerEstablishment paysFromQuebec attributable =>
    paysFromQuebec || attributable

inductive ContributionRemunerationTiming where
  | regularPayPeriod
  | premiumRetroactiveIncreaseVacationTrusteeCustodianOrNonregularPay

def section39_0_1UsesOrdinaryReportingLocation : ContributionRemunerationTiming → Bool
  | .regularPayPeriod => false
  | .premiumRetroactiveIncreaseVacationTrusteeCustodianOrNonregularPay => true

structure CrossEmployerContributionFacts where
  employeeOfOutsideQuebecEstablishmentSuppliedServiceInQuebecForOtherEmployer : Bool
  otherEmployerHadQuebecEstablishmentAtServiceTime : Bool
  serviceInOrdinaryDutiesForOwnEmployer : Bool
  serviceInRegularOngoingActivitiesOfOtherEmployer : Bool
  sameTypeAsEmployeesInComparableEnterprise : Bool
  amountNotOtherwiseIncludedInOtherEmployersContributionBase : Bool
  revenueMinisterFindsNoContributionReductionObjectiveOrAnticipatedResult : Bool

def section39_0_1OtherEmployerDeemedToPay (facts : CrossEmployerContributionFacts) : Bool :=
  facts.employeeOfOutsideQuebecEstablishmentSuppliedServiceInQuebecForOtherEmployer &&
    facts.otherEmployerHadQuebecEstablishmentAtServiceTime &&
    facts.serviceInOrdinaryDutiesForOwnEmployer &&
    facts.serviceInRegularOngoingActivitiesOfOtherEmployer &&
    facts.sameTypeAsEmployeesInComparableEnterprise &&
    facts.amountNotOtherwiseIncludedInOtherEmployersContributionBase &&
    !facts.revenueMinisterFindsNoContributionReductionObjectiveOrAnticipatedResult

inductive ExpiredClothingDecree where
  | mensAndBoysShirts
  | womensClothing
  | mensClothing
  | leatherGloves

/-- Both rates use the same caller-supplied denominator. Return the exact
numerator of the total, leaving conversion and lawful rounding to the caller. -/
def section39_0_2ContributionNumerator
    (quebecRemunerationPaidOrDeemed baseRateNumerator : Nat)
    (supplement : Option (ExpiredClothingDecree × Nat × Nat)) : Nat :=
  quebecRemunerationPaidOrDeemed * baseRateNumerator +
    match supplement with
    | none => 0
    | some (_, qualifyingPortion, supplementaryRateNumerator) =>
      qualifyingPortion * supplementaryRateNumerator

def section39_0_3PaymentComplies (paidToRevenueMinister prescribedFormEnclosed : Bool)
    (paymentDay applicableTaxReturnDeadline : Nat) : Bool :=
  paidToRevenueMinister && prescribedFormEnclosed && decide (paymentDay ≤ applicableTaxReturnDeadline)

def section39_0_4AnnualStatementComplies
    (annual filingUsesPrescribedForm coversAllRemunerationSubjectToContribution : Bool) : Bool :=
  annual && filingUsesPrescribedForm && coversAllRemunerationSubjectToContribution

def section39_0_5AnnualNetRemittance (collectibleContribution refunds agreedCollectionExpenses :
    Nat) : Nat :=
  collectibleContribution - (refunds + agreedCollectionExpenses)

def section39_0_6ContributionChapterIsFiscalLaw : Bool := true

def section39_0_6FiscalRulesTakePrecedence (sectionNumber : Nat) : Bool :=
  decide (sectionNumber = 115 ∨ sectionNumber = 144)

end QuebecLaw.LabourStandards
