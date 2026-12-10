/-! Partial A-32.1 model of federation membership and funds. -/
namespace QuebecLaw.Insurers.FederationMembershipAndFunds

structure AuxiliaryApplication where
  nameAndHeadOfficeAddress : Prop
  financialStructure : Prop
  regulatoryAuthority : Prop
  otherPrescribedInformation : Prop
  directorAndOfficerNamesAndDomiciliaryAddresses : Prop
  applicableAuditedAndHomeRegulatorStatements : Prop
  threeYearForecasts : Prop
  otherPrescribedDocuments : Prop

def AuxiliaryApplication.complete (facts : AuxiliaryApplication) : Prop :=
  facts.nameAndHeadOfficeAddress ∧ facts.financialStructure ∧ facts.regulatoryAuthority ∧
    facts.otherPrescribedInformation ∧ facts.directorAndOfficerNamesAndDomiciliaryAddresses ∧
    facts.applicableAuditedAndHomeRegulatorStatements ∧ facts.threeYearForecasts ∧
    facts.otherPrescribedDocuments

def admissionReviewProcessCompliant (bothPartiesAccessRecord
    bothMaySubmitObservations : Prop) : Prop :=
  bothPartiesAccessRecord ∧ bothMaySubmitObservations

def admissionDecisionSuspended (mutualReviewApplicationFiled : Prop) : Prop :=
  mutualReviewApplicationFiled

def withdrawalReviewProcedureCompliant (concurrentSection146Review section166NoticeToBoth
    sections167And168ApplyAsAdapted : Prop) : Prop :=
  concurrentSection146Review ∧ section166NoticeToBoth ∧ sections167And168ApplyAsAdapted

inductive FederationCharge where
  | assessment (consideredNecessaryForOperation : Prop)
  | serviceFee (companyUsedService : Prop)

def FederationCharge.allowed : FederationCharge → Prop
  | .assessment qualifying | .serviceFee qualifying => qualifying

def guaranteeRepaymentAmount (contributions proportionateSurplus : Nat) : Nat :=
  min contributions proportionateSurplus

def guaranteeRepaymentTimingCompliant (inFollowingOrLaterFiscalYear : Prop) : Prop :=
  inFollowingOrLaterFiscalYear

inductive GuaranteeFundUse where
  | section387Suretyship | loanOrGrantToMember | guaranteeMemberBorrowing
  | acquireMemberAssets | acquireMemberShares | other

def GuaranteeFundUse.permitted : GuaranteeFundUse → Prop
  | .other => False
  | _ => True

def segregatedFundOfferingAvailable (establishesOrIncreasesSegregatedInvestmentFund : Prop) :
    Prop :=
  establishesOrIncreasesSegregatedInvestmentFund

def segregatedPatrimonyUseCompliant (performsContributionClaimsAndNoOtherObligations : Prop) :
    Prop :=
  performsContributionClaimsAndNoOtherObligations

def segregatedRuleTransposedToControlledFund
    (appliesToSegregatedFunds : Prop) (label : Nat) : Prop :=
  appliesToSegregatedFunds ∧ label ≠ 428 ∧ label ≠ 429

/-- Section 404.1. Prior authorization and eight information or documentary classes. -/
def auxiliaryAdmissionApplicationCompliant
    (authorizationObtainedBeforeAdmission : Prop) (facts : AuxiliaryApplication) : Prop :=
  authorizationObtainedBeforeAdmission ∧ facts.complete

/-- Section 404.2. Mandatory authorization in qualifying case. -/
def authorityMustAuthorizeAuxiliaryAdmission
    (byLawConditionsMet noSeriousGroundsOfInterferenceWithManagementOrCommercialPractice : Prop) : Prop :=
  byLawConditionsMet ∧ noSeriousGroundsOfInterferenceWithManagementOrCommercialPractice

/-- Section 405. Admission decision to applicant or promoters and copy to Authority. -/
def admissionDecisionNoticeCompliant
    (decisionSentToCompanyOrApplicablePromoters copyToAuthority : Prop) : Prop :=
  decisionSentToCompanyOrApplicablePromoters ∧ copyToAuthority

/-- Section 405.1. Admission deems auxiliary part of federation financial group. -/
def auxiliaryDeemedInFinancialGroup
    (federationAdmittedAuxiliary : Prop) : Prop :=
  federationAdmittedAuxiliary

/-- Section 406. Review within 15 days, access and submissions rights and separate effect of filing. -/
def mutualAdmissionReviewTimely
    (mutualCompanyAppliedToAuthority : Prop) (daysFromReceipt : Nat) : Prop :=
  mutualCompanyAppliedToAuthority ∧ daysFromReceipt ≤ 15

/-- Section 407. Reasoned final decision sent to mutual company and federation. -/
def reviewDecisionCompliant
    (reasonsIncluded sentToMutualCompanyAndFederation : Prop) : Prop :=
  reasonsIncluded ∧ sentToMutualCompanyAndFederation

/-- Section 408. Withdrawal capacity test, simultaneous review, prescribed notice and adapted contestation. -/
def mutualCompanyWithdrawalPermitted
    (memberMutual authorityFindsFederationCanStillMeetObligations : Prop) : Prop :=
  memberMutual ∧ authorityFindsFederationCanStillMeetObligations

/-- Section 409. At least 30 days' notice and auxiliary five-year protection except Authority requirement. -/
def expulsionProcedureCompliant
    (noticeOfDecisionSentToCompanyAndAuthority : Prop) (daysBeforeExpulsion : Nat) (auxiliaryWithinFiveYearsOfAdmission authorityRequiresExpulsion : Prop) : Prop :=
  noticeOfDecisionSentToCompanyAndAuthority ∧ 30 ≤ daysBeforeExpulsion ∧ (auxiliaryWithinFiveYearsOfAdmission → authorityRequiresExpulsion)

/-- Section 410. Sections 406–407 apply to expulsion of member company with adaptations. -/
def adaptedReviewSectionsApply
    (federationDecisionToExpelMemberCompany : Prop) : Prop :=
  federationDecisionToExpelMemberCompany

/-- Section 410.1. Authority expulsion requirement based on by-law breach or serious reasons. -/
def authorityMayRequireAuxiliaryExpulsion
    (auxiliaryBreachesApplicableByLaws seriousGroundsOfUnsoundManagementOrMembershipAgainstFederationInterest : Prop) : Prop :=
  auxiliaryBreachesApplicableByLaws ∨ seriousGroundsOfUnsoundManagementOrMembershipAgainstFederationInterest

/-- Section 411. Director representation, one vote each and 30% cap on auxiliary voting rights exercised. -/
def federationMeetingVotesCompliant
    (directorsDesignatedUnderByLaws eachHasOnlyOneVote : Prop) (auxiliaryVotes totalVotingRights : Nat) : Prop :=
  directorsDesignatedUnderByLaws ∧ eachHasOnlyOneVote ∧ 10 * auxiliaryVotes ≤ 3 * totalVotingRights

/-- Section 412. Board special meeting and two-thirds confirmation of by-law amendments. -/
def specialMeetingAndConfirmationCompliant
    (decisionNeedsTwoThirds boardCalledSpecialMeeting byLawAmendment : Prop) (votesInFavour representativesPresent : Nat) : Prop :=
  (decisionNeedsTwoThirds → boardCalledSpecialMeeting) ∧ (byLawAmendment → 2 * representativesPresent ≤ 3 * votesInFavour)

/-- Section 413. Minimum quorum one-third of all representatives. -/
def meetingQuorumFloorSatisfied
    (quorum allRepresentatives : Nat) : Prop :=
  allRepresentatives ≤ 3 * quorum

/-- Section 414. One-third of member and auxiliary companies may requisition meeting. -/
def specialMeetingRequisitionAvailable
    (noticeStatesPurposes : Prop) (requisitioningCompanies totalCompanies : Nat) : Prop :=
  noticeStatesPurposes ∧ totalCompanies ≤ 3 * requisitioningCompanies

/-- Section 415. Assessments necessary to operate and fees for using services. -/
def federationChargeAllowed
    (charge : FederationCharge) : Prop :=
  charge.allowed

/-- Section 416. Protective purpose and capital sources. -/
def guaranteeFundStructureCompliant
    (financialSupportProtectsInsuredsAndContractHolders capitalFromMemberContributionsAndApplicableLiquidationRemainder : Prop) : Prop :=
  financialSupportProtectsInsuredsAndContractHolders ∧ capitalFromMemberContributionsAndApplicableLiquidationRemainder

/-- Section 417. Capital amount determined and disclosed with reasons and updates. -/
def guaranteeCapitalNoticeCompliant
    (federationDeterminedCapital informedAuthorityAmountAndReasons applicableModificationCircumstancesExplained : Prop) : Prop :=
  federationDeterminedCapital ∧ informedAuthorityAmountAndReasons ∧ applicableModificationCircumstancesExplained

/-- Section 418. Federation creditors have no rights to fund assets. -/
def federationCreditorBarApplies
    (creditorOfFederation assetsOfGuaranteeFund : Prop) : Prop :=
  creditorOfFederation ∧ assetsOfGuaranteeFund

/-- Section 419. Require member contributions if needed to maintain capital. -/
def requiredContributionCompliant
    (necessaryToMaintainGuaranteeCapital requiredContributionsFromMembers : Prop) : Prop :=
  necessaryToMaintainGuaranteeCapital → requiredContributionsFromMembers

/-- Section 420. Annual total and aggregate proportion by member. -/
def annualGuaranteeStatementCompliant
    (sentAnnuallyToEachMember listsTotalSinceAdmission andItsProportionOfAllMemberContributions : Prop) : Prop :=
  sentAnnuallyToEachMember ∧ listsTotalSinceAdmission ∧ andItsProportionOfAllMemberContributions

/-- Section 421. Request with minimum 90-day notice, lesser-of repayment and next fiscal-year rule separately. -/
def guaranteeRepaymentRequestTimely
    (resignedOrExpelled writtenNotice : Prop) (daysBeforeFiscalYearEnd : Nat) : Prop :=
  resignedOrExpelled ∧ writtenNotice ∧ 90 ≤ daysBeforeFiscalYearEnd

/-- Section 422. Proportional rebates from fund revenue. -/
def guaranteeRebatePermitted
    (paidToMembers fromFundRevenue usesSection420ContributionProportion : Prop) : Prop :=
  paidToMembers ∧ fromFundRevenue ∧ usesSection420ContributionProportion

/-- Section 423. Suretyship and four other enumerated uses for member support. -/
def guaranteeFundUsePermitted
    (use : GuaranteeFundUse) : Prop :=
  use.permitted

/-- Section 424. Management correction measures during support. -/
def managementCorrectionMeasuresAvailable
    (providesMemberSupport measuresAimedAtCorrectingManagement : Prop) : Prop :=
  providesMemberSupport ∧ measuresAimedAtCorrectingManagement

/-- Section 425. Redemption bound by outstanding shares, half of net profit and statutory sustainability limit. -/
def annualShareRedemptionWithinCap
    (amount unrepaidShareBalance netProfit sustainabilityCap : Nat) : Prop :=
  amount ≤ unrepaidShareBalance ∧ 2 * amount ≤ netProfit ∧ amount ≤ sustainabilityCap

/-- Section 426. Board-approved policy, content and transmission on request. -/
def guaranteeInvestmentPolicyCompliant
    (boardApproved appropriateDiversification describesPermittedInvestmentsAndTransactionsAndLimits authorityRequested sentToAuthority : Prop) : Prop :=
  boardApproved ∧ appropriateDiversification ∧ describesPermittedInvestmentsAndTransactionsAndLimits ∧ (authorityRequested → sentToAuthority)

/-- Section 427. Federation follows approved policy. -/
def guaranteeInvestmentPolicyFollowed
    (federationFollowsBoardApprovedPolicy : Prop) : Prop :=
  federationFollowsBoardApprovedPolicy

/-- Section 428. Segregated investment funds by resolution, with securities and negotiable instrument authority. -/
def segregatedFundEstablishmentPermitted
    (establishedByResolution separateFromOtherAssets investsToGrowContributions : Prop) : Prop :=
  establishedByResolution ∧ separateFromOtherAssets ∧ investsToGrowContributions

/-- Section 429. Proportional claim against federation, enforceable from distinct patrimony reserved for those claims. -/
def segregatedFundContributionRightApplies
    (contributes underByLawTerms proportionateParticipationInNetRevenueAndCapital : Prop) : Prop :=
  contributes ∧ underByLawTerms ∧ proportionateParticipationInNetRevenueAndCapital

/-- Section 430. Controlled group investment fund, with adapted provisions except sections 428 and 429. -/
def controlledGroupDesignationPermitted
    (federationControls groupSolePurposeInvestsSecuritiesProceedsForGrowth : Prop) : Prop :=
  federationControls ∧ groupSolePurposeInvestsSecuritiesProceedsForGrowth

end QuebecLaw.Insurers.FederationMembershipAndFunds
