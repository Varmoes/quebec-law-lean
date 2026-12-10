namespace QuebecLaw.Cooperatives.RegulationNamesAndStatements

def nameRequirements1 (includesApplicableActExpression containsDistinctiveFeature : Prop) : Prop :=
  includesApplicableActExpression ∧ containsDistinctiveFeature

def distinctiveFeaturePermitted2 (consistsOnlyOfNumbersOrInitials : Prop) : Prop :=
  ¬ consistsOnlyOfNumbersOrInitials

def personalNamePermitted3 (nameOfLivingPerson nameOfDeceasedPerson writtenConsentFromLivingPerson
    writtenConsentFromLegalHeirs writtenConsentFromLegalRepresentative : Prop) : Prop :=
  (nameOfLivingPerson → writtenConsentFromLivingPerson) ∧
    (nameOfDeceasedPerson → writtenConsentFromLegalHeirs ∨ writtenConsentFromLegalRepresentative)

/-- Revenue is measured in cents for the fiscal year preceding the auditor's appointment. -/
def scheduleOneApplies4 (cooperative : Prop) (precedingYearRevenueCents : Nat) : Prop :=
  cooperative ∧ precedingYearRevenueCents < 25000000

def disclosureSatisfies4 (allApplicableScheduleOneInformationDisclosed : Prop) : Prop :=
  allApplicableScheduleOneInformationDisclosed

def cpaStandardsApply5 (cooperativeFederationOrConfederation sectionFourApplies : Prop) : Prop :=
  cooperativeFederationOrConfederation ∧ ¬ sectionFourApplies

def equityPresentation6 (rebatesAsLoansExist rebatesLastInLiabilities equityFollowsLiabilities
    membersAndEntityEquitySeparate memberEquityOnlyPaidCommonAndPreferred : Prop) : Prop :=
  (rebatesAsLoansExist → rebatesLastInLiabilities) ∧ equityFollowsLiabilities ∧
    membersAndEntityEquitySeparate ∧ memberEquityOnlyPaidCommonAndPreferred

def entityEquityContents6 (section143Amounts generalReserve futureRebateReserve enhancementReserve
    applicableContributedSurplusAndAppraisalCredits : Prop) : Prop :=
  section143Amounts ∧ generalReserve ∧ futureRebateReserve ∧ enhancementReserve ∧
    applicableContributedSurplusAndAppraisalCredits

def surplusTerminology6 (usesSurplusEarnings usesOperatingSurplus suppliesGoodsOrServices
    usesProfits : Prop) : Prop :=
  (usesSurplusEarnings ∨ usesOperatingSurplus) ∧
    (usesOperatingSurplus → suppliesGoodsOrServices) ∧ ¬ usesProfits

def deficitTerminology6 (usesDeficitInsteadOfLoss : Prop) : Prop := usesDeficitInsteadOfLoss

def generalReserveStatement6 (replacesRetainedEarnings previousBalance precedingAllocableSurplus
    latestAnnualMeetingRebates taxes applicableAdjustments deficitIncludingInterestNetOfPriorReserveDraws :
    Prop) : Prop :=
  replacesRetainedEarnings ∧ previousBalance ∧ precedingAllocableSurplus ∧ latestAnnualMeetingRebates ∧
    taxes ∧ applicableAdjustments ∧ deficitIncludingInterestNetOfPriorReserveDraws

def futureRebateReserveStatement6 (applicable previousBalance priorSurplusAllocatedByBoard currentRebates :
    Prop) : Prop :=
  applicable → previousBalance ∧ priorSurplusAllocatedByBoard ∧ currentRebates

def enhancementReserveStatement6 (applicable previousBalance priorSurplusAllocatedByBoard currentRebates
    applicableDeficitWithInterestShown : Prop) (deduction availableReserve : Nat) : Prop :=
  applicable → previousBalance ∧ priorSurplusAllocatedByBoard ∧ currentRebates ∧
    applicableDeficitWithInterestShown ∧ deduction ≤ availableReserve

def allocationNotes7 (boardRecommendations resultingTaxes statementEffects : Prop) : Prop :=
  boardRecommendations ∧ resultingTaxes ∧ statementEffects

/-- Use signed amounts in the same units. A deficit is represented as a negative net result. -/
def allocationResult8 (netResult : Int) (preferredInterestPaid : Nat) : Int :=
  netResult - Int.ofNat preferredInterestPaid

def debtsForAct1469 (liabilities : List Nat) : Nat := liabilities.sum

def otherEarningsPresentation10 (afterOperatingResult includesApplicableRebates
    includesApplicableChapter3480Items : Prop) : Prop :=
  afterOperatingResult ∧ includesApplicableRebates ∧ includesApplicableChapter3480Items

def formerMemberValueDisclosureRequired11 (valueOfSharesHeldByFormerOrDeceased paidUpShareValue : Nat) :
    Prop :=
  5 * paidUpShareValue < 100 * valueOfSharesHeldByFormerOrDeceased

def separateNotes11 (qualifyingShareCount paymentTerms conditionalFormerMemberValue
    proportionOfBusinessWithMembers aggregateCoveredFinancialAssistance : Prop) : Prop :=
  qualifyingShareCount ∧ paymentTerms ∧ conditionalFormerMemberValue ∧
    proportionOfBusinessWithMembers ∧ aggregateCoveredFinancialAssistance

end QuebecLaw.Cooperatives.RegulationNamesAndStatements
