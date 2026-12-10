import Std

namespace QuebecLaw.TrustCompanies.InvestmentsAndGovernance

/-- Section 61. -/
def retainedShareRegisterComplies (upToDate describesSection60Shares explainsRetention : Prop) : Prop :=
  upToDate ∧ describesSection60Shares ∧ explainsRetention

/-- Section 62. Classifies the appropriate consideration or contribution
to include according to organizational form. -/
inductive OrganizationKind where
  | businessCorporation | jointStockCompany | cooperativeOrMutualCompany
  | generalPartnership | limitedPartnership

inductive CapitalSource where
  | shareCapitalConsideration | capitalStockConsideration | cooperativeOrMutualShareConsideration
  | eachPartnerContributionForShare | specialPartnerContributionsToCommonStock
  deriving DecidableEq

def contributedCapitalSource : OrganizationKind → CapitalSource
  | .businessCorporation => .shareCapitalConsideration
  | .jointStockCompany => .capitalStockConsideration
  | .cooperativeOrMutualCompany => .cooperativeOrMutualShareConsideration
  | .generalPartnership => .eachPartnerContributionForShare
  | .limitedPartnership => .specialPartnerContributionsToCommonStock

/-- Section 63. The deposit exception applies even when acting as
administrator of the property of others. -/
def investmentDivisionApplies (administersPropertyOfOthers administersReceivedDeposits
    authorizedDepositInstitutionActivity : Prop) : Prop :=
  ¬ administersPropertyOfOthers ∨ (administersReceivedDeposits ∧ authorizedDepositInstitutionActivity)

def depositAdministrationDisplacesPropertyOfOthersRules (administersReceivedDeposits
    authorizedDepositInstitutionActivity : Prop) : Prop :=
  administersReceivedDeposits ∧ authorizedDepositInstitutionActivity

def section59ExcludedByDepositAdministration : Bool := false

/-- Section 64. -/
def depositWithinActDefinition (depositOfMoneyUnderI1322 : Prop) : Prop := depositOfMoneyUnderI1322

/-- Section 65. -/
def investmentPolicyComplies (adoptedAndBoardApproved matchesInvestmentAndLiabilityMaturities
    adequatelyDiversifies describesAuthorizedTypesAndLimits requestedByAuthority sentToAuthority :
    Prop) : Prop :=
  adoptedAndBoardApproved ∧ matchesInvestmentAndLiabilityMaturities ∧ adequatelyDiversifies ∧
    describesAuthorizedTypesAndLimits ∧ (requestedByAuthority → sentToAuthority)

/-- Section 66. -/
def investmentActivityComplies (followsBoardApprovedInvestmentPolicy : Prop) : Prop :=
  followsBoardApprovedInvestmentPolicy

/-- Section 67. Monetary amounts use the same unit. -/
def depositAssetsSegregated (separateAssets totalMoneyReceivedAsDeposits : Nat)
    (identifiedAndSeparatelyAccounted : Prop) : Prop :=
  separateAssets = totalMoneyReceivedAsDeposits ∧ identifiedAndSeparatelyAccounted

def useOfSegregatedDepositAssetsPermitted (usedToRepayDeposits
    onlyRemainingBalanceAfterRepaymentUsedForOtherObligations : Prop) : Prop :=
  usedToRepayDeposits ∨ onlyRemainingBalanceAfterRepaymentUsedForOtherObligations

/-- Section 68. Use basis points, where 3000 denotes 30%. -/
def securitiesHoldingExceedsSection68Limits (valueShare votingShare : Nat) : Prop :=
  3000 < valueShare ∨ 3000 < votingShare

def coOwnershipWithinSection68ForbiddenBand (companyShare companyAndAffiliatesShare : Nat) :
    Prop :=
  3000 < companyShare ∧ companyAndAffiliatesShare ≤ 5000

/-- Section 69. -/
def holdingMayExceedSection68UnderControlOrRegulation (companyWillControlAfterAcquisition
    caseDeterminedByGovernmentRegulation : Prop) : Prop :=
  companyWillControlAfterAcquisition ∨ caseDeterminedByGovernmentRegulation

/-- Section 70. -/
def accessoryGuaranteeExceptionApplies (obtainsOrPreservesAccessoryGuarantee
    guaranteeForInvestmentOrOtherFinancialTransaction : Prop) : Prop :=
  obtainsOrPreservesAccessoryGuarantee ∧ guaranteeForInvestmentOrOtherFinancialTransaction

/-- Section 71. -/
def mustDisposeOfNoncompliantProperty (holdsInBreachOfSection68 marketConditionsPermitDisposal :
    Prop) : Prop :=
  holdsInBreachOfSection68 ∧ marketConditionsPermitDisposal

/-- Section 72. -/
def directorSolidaryLiabilityAttaches (agreedToSection68Breach resultingCompanyLoss
    actedWithReasonablePrudenceAndDiligence : Prop) : Prop :=
  agreedToSection68Breach ∧ resultingCompanyLoss ∧ ¬ actedWithReasonablePrudenceAndDiligence

def courtMayRelieveDirector (actedReasonably honestly loyally courtConsidersReliefFair : Prop) :
    Prop :=
  actedReasonably ∧ honestly ∧ loyally ∧ courtConsidersReliefFair

/-- Section 73. -/
def boardSizeComplies (directors : Nat) : Prop := 7 ≤ directors

/-- Section 74. -/
def resignationDeclarationComplies (writtenReasonsToCompany writtenReasonsToAuthority : Prop) :
    Prop :=
  writtenReasonsToCompany ∧ writtenReasonsToAuthority

/-- Section 75. -/
def boardPrudentialOversightComplies (ensuresSoundCommercialAndPrudentManagementPractices
    designatedDirectorsOrCommittee detectsDeviations responsibilityReportWithinThreeMonthsOfYearEnd :
    Prop) : Prop :=
  ensuresSoundCommercialAndPrudentManagementPractices ∧ designatedDirectorsOrCommittee ∧
    detectsDeviations ∧ responsibilityReportWithinThreeMonthsOfYearEnd

/-- Section 76. -/
def directorsMustNotifyBoard (awareOfLikelyAppreciableFinancialDeterioration
    awareOfPrudentManagementDeparture awareOfCommercialPracticesDeparture : Prop) : Prop :=
  awareOfLikelyAppreciableFinancialDeterioration ∨ awareOfPrudentManagementDeparture ∨
    awareOfCommercialPracticesDeparture

/-- Section 77. -/
def mustEscalateSituationToAuthority (notifiedBoardUnderSection76 findsSituationUncorrected :
    Prop) : Prop :=
  notifiedBoardUnderSection76 ∧ findsSituationUncorrected

def escalationContentsComply (copyOfNotice descriptionOfRelevantSubsequentEvents
    otherInformationDeemedRelevant : Prop) : Prop :=
  copyOfNotice ∧ descriptionOfRelevantSubsequentEvents ∧ otherInformationDeemedRelevant

/-- Section 78. -/
def civilLiabilityProtectionApplies (designatedDirectorMadeCoveredNoticeInGoodFaith
    personProvidedCoveredDocumentsOrInformationInGoodFaith directorMadeSection74Declaration : Prop) :
    Prop :=
  designatedDirectorMadeCoveredNoticeInGoodFaith ∨ personProvidedCoveredDocumentsOrInformationInGoodFaith ∨
    directorMadeSection74Declaration

/-- Section 79. -/
def boardEmploymentCompositionComplies (totalDirectors directorsOutsideCompanyAndItsControlledGroups :
    Nat) : Prop :=
  totalDirectors < 2 * directorsOutsideCompanyAndItsControlledGroups

/-- Section 80. -/
def directorAndCommitteePolicyComplies (policyImplemented fostersIndependence fostersCompetence
    fostersDiversity : Prop) : Prop :=
  policyImplemented ∧ fostersIndependence ∧ fostersCompetence ∧ fostersDiversity

/-- Section 81. -/
def boardEstablishedRequiredCommittees (auditCommitteeOfBoard ethicsCommitteeOfBoard : Prop) : Prop :=
  auditCommitteeOfBoard ∧ ethicsCommitteeOfBoard

/-- Section 82. Count only directors outside all four disqualifying categories
among the independent majority. -/
def committeeCompositionComplies (totalDirectors directorsOutsideExcludedCategories : Nat) : Prop :=
  3 ≤ totalDirectors ∧ totalDirectors < 2 * directorsOutsideExcludedCategories

/-- Section 83. -/
inductive CommitteeException where
  | alternativeComposition | oneCommitteeAlsoExercisesOtherFunctions

def authorityMayPermitCommitteeException (_exception : CommitteeException)
    (companyDemonstratesNoAdverseEffectOnFunctions : Prop) : Prop :=
  companyDemonstratesNoAdverseEffectOnFunctions

/-- Section 84. -/
def auditCommitteeReviewComplies (reviewedAllStatementsBeforeBoard
    auditorNotifiedOfAllMeetings attendsWhenConvened opportunityForAuditorToBeHeard
    errorsAndMisstatementsCorrected shareholdersInformedIfStatementsWereSent : Prop) : Prop :=
  reviewedAllStatementsBeforeBoard ∧ auditorNotifiedOfAllMeetings ∧ attendsWhenConvened ∧
    opportunityForAuditorToBeHeard ∧ errorsAndMisstatementsCorrected ∧ shareholdersInformedIfStatementsWereSent

/-- Section 85. -/
def ethicsRulesAdoptionComplies (adoptedByEthicsCommittee sentToAuthority
    coversDirectorAndOfficerConduct coversRestrictedPartyDealings coversRestrictedPartyContractTerms :
    Prop) : Prop :=
  adoptedByEthicsCommittee ∧ sentToAuthority ∧ coversDirectorAndOfficerConduct ∧
    coversRestrictedPartyDealings ∧ coversRestrictedPartyContractTerms

/-- Section 86. -/
def ethicsRuleCompliance (companyFollowsRules boardBound : Prop) : Prop := companyFollowsRules ∧ boardBound

/-- Section 87. -/
def ethicsCommitteeEnforcementComplies (monitorsCompliance writtenViolationNoticesSentWithoutDelay :
    Prop) : Prop :=
  monitorsCompliance ∧ writtenViolationNoticesSentWithoutDelay

/-- Section 88. -/
def annualEthicsReportComplies (withinTwoMonthsAfterYearEnd sentToAuthority
    memberNamesAndAddresses committeeMembershipChanges knownConflictsAndRestrictedPartyContracts
    enforcementMeasures violations : Prop) : Prop :=
  withinTwoMonthsAfterYearEnd ∧ sentToAuthority ∧ memberNamesAndAddresses ∧
    committeeMembershipChanges ∧ knownConflictsAndRestrictedPartyContracts ∧ enforcementMeasures ∧ violations

/-- Sections 89–90. -/
def restrictedPartyArmLengthRuleApplies (dealingWithRestrictedParty directorRemuneration
    employmentContractMatter : Prop) : Prop :=
  dealingWithRestrictedParty ∧ ¬ directorRemuneration ∧ ¬ employmentContractMatter

def restrictedPartyContractComplies (armLengthRuleApplies
    noLessAdvantageousForCompanyThanArmLengthContract : Prop) : Prop :=
  armLengthRuleApplies → noLessAdvantageousForCompanyThanArmLengthContract

end QuebecLaw.TrustCompanies.InvestmentsAndGovernance
