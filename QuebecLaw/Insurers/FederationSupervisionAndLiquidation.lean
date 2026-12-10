namespace QuebecLaw.Insurers.FederationSupervisionAndLiquidation

def annualFundAssessmentSatisfied431 (assessedThisYear : Bool) : Bool :=
  assessedThisYear

def disclosureStandardApplies431 (participantMember otherHolderIssuedSecuritiesForFundContribution :
    Bool) : Bool :=
  participantMember || otherHolderIssuedSecuritiesForFundContribution

inductive FederationPower432 where
  | developMemberActivityPolicies
  | examineMemberBooks
  | requireInformationOrDocuments
  | fixedPeriodSupervisionOrManagementAgreement
  | designateReinsurers
  | negotiateReinsurance
  | actAsReceiver
  | actAsLiquidatorOrSequestrator

def listedFederationPowerAvailable432 (considersNecessary specifiedPeriod compliesWithReceivershipLaw :
    Bool) : FederationPower432 → Bool
  | .requireInformationOrDocuments => considersNecessary
  | .fixedPeriodSupervisionOrManagementAgreement => specifiedPeriod
  | .actAsReceiver => compliesWithReceivershipLaw
  | _ => true

def soleFederationLiability433 (memberHeldLiableUnderChapterIIIOfTitleII : Bool) : Bool :=
  memberHeldLiableUnderChapterIIIOfTitleII

def financialGroupProhibitionApplies433 (actOrOmissionWouldViolateIfDoneByOne
    groupsBelongToFederationFinancialGroup : Bool) : Bool :=
  actOrOmissionWouldViolateIfDoneByOne && groupsBelongToFederationFinancialGroup

def memberServicesSufficient434 (auditorProvided actuaryProvided : Bool) : Bool :=
  auditorProvided && actuaryProvided

def memberAuthorizationSufficient435 (authorizedByBoard boardTermsMet
    coveredActivityOrControl : Bool) : Bool :=
  authorizedByBoard && boardTermsMet && coveredActivityOrControl

def memberFirmRegistrationAvailable436 (memberCompany registrationUnderD9_2 : Bool) : Bool :=
  memberCompany && registrationUnderD9_2

def territoryResolutionSufficient437 (votesFor votesCastByRepresentingDirectors : Nat) : Bool :=
  votesCastByRepresentingDirectors > 0 && votesFor <= votesCastByRepresentingDirectors &&
    votesFor * 4 >= votesCastByRepresentingDirectors * 3

def presumptionAvailable438 (mutualMemberOfMemberCompany thirdPerson : Bool) : Bool :=
  mutualMemberOfMemberCompany || thirdPerson

def commonBylawsAdopted439 (memberCompanyMeeting specialResolution : Bool) : Bool :=
  memberCompanyMeeting && specialResolution

def differingMemberBylawsAllowed439 (specialResolution concernsOwnAffairs withinCommonBylawPermission :
    Bool) : Bool :=
  specialResolution && concernsOwnAffairs && withinCommonBylawPermission

def delegationSufficient440 (meetingDelegatesToFederationBoard specialResolution : Bool) : Bool :=
  meetingDelegatesToFederationBoard && specialResolution

def memberBylawTransmissionSufficient441 (memberSentToFederation federationSentToAuthority : Bool) :
    Bool :=
  memberSentToFederation && federationSentToAuthority

def inspectionRequired442 (biennialInspectionDue federationConsidersNecessaryToProtectInsuredsAndHolders :
    Bool) : Bool :=
  biennialInspectionDue || federationConsidersNecessaryToProtectInsuredsAndHolders

def inspectionReportSufficient442 (sentToAuthority sentToMemberBoard meetingCalledOrBoardRequests
    reportPresentedToDirectors requestedExplanationsSupplied : Bool) : Bool :=
  sentToAuthority && sentToMemberBoard &&
    (!meetingCalledOrBoardRequests || (reportPresentedToDirectors && requestedExplanationsSupplied))

def firmInspectionAvailable443 (agreementWithAuthority memberRegisteredAsFirm : Bool) : Bool :=
  agreementWithAuthority && memberRegisteredAsFirm

def specialMeetingOrderAvailable444 (completedInspection inspectedCompanyMutualMembers :
    Bool) : Bool :=
  completedInspection && inspectedCompanyMutualMembers

def fundAccountingSufficient445 (ownBooksAndAccounts separateGuaranteeFundAccounts
    separateAccountsForEachApplicableSegregatedFund : Bool) : Bool :=
  ownBooksAndAccounts && separateGuaranteeFundAccounts &&
    separateAccountsForEachApplicableSegregatedFund

def federationAuditSufficient446 (booksAndAccountsAuditedAnnually : Bool) : Bool :=
  booksAndAccountsAuditedAnnually

def fundFiscalYear447 (federationFiscalYear : Nat) : Nat :=
  federationFiscalYear

def auditorChapterApplies448 (federationAuditor : Bool) : Bool :=
  federationAuditor

structure AnnualReport449 where
  directorsNamesAndAddresses : Bool
  federationFinancialStatements : Bool
  guaranteeAndApplicableInvestmentFundStatements : Bool
  memberGuaranteeFundContributions : Bool
  auditorReports : Bool
  latestApplicableAuditedAuxiliaryStatements : Bool
  copiesSentToMembers : Bool

def annualReportSufficient449 (f : AnnualReport449) : Bool :=
  f.directorsNamesAndAddresses && f.federationFinancialStatements &&
    f.guaranteeAndApplicableInvestmentFundStatements && f.memberGuaranteeFundContributions &&
    f.auditorReports && f.latestApplicableAuditedAuxiliaryStatements && f.copiesSentToMembers

def annualStatementSufficient450 (authorityFormAndContents fiscalClosingDate
    separatelyShowsFederationAndGuaranteeFund certifiedByTwoDirectors
    outstandingReportAndDirectorOfficerResumesAttached : Bool) : Bool :=
  authorityFormAndContents && fiscalClosingDate && separatelyShowsFederationAndGuaranteeFund &&
    certifiedByTwoDirectors && outstandingReportAndDirectorOfficerResumesAttached

def annualSubmissionSufficient451 (statementAndAttachmentsSentToAuthority onSpecifiedDate :
    Bool) : Bool :=
  statementAndAttachmentsSentToAuthority && onSpecifiedDate

def liquidationDissolutionAuthorized452 (ministerOrder : Bool) : Bool :=
  ministerOrder

def liquidatorDesignationRequired452 (ministerOrderedDissolution authorityActsAsLiquidator :
    Bool) : Bool :=
  ministerOrderedDissolution && !authorityActsAsLiquidator

def dissolutionAvailable453 (ministerConsidersAdvisable defaultNotRemediedInTime
    organizationMeetingLate missedTwoConsecutiveAnnualMeetings : Bool)
    (mutualCompanyMembers : Nat) : Bool :=
  ministerConsidersAdvisable && defaultNotRemediedInTime &&
    (organizationMeetingLate || mutualCompanyMembers < 5 || missedTwoConsecutiveAnnualMeetings)

def defaultNoticeSufficient454 (sentToFederation statesDefault statesPossibleDissolution
    statesTimeForRemedyOrObservations publishedInBulletin : Bool) : Bool :=
  sentToFederation && statesDefault && statesPossibleDissolution &&
    statesTimeForRemedyOrObservations && publishedInBulletin

def defaultReportRequired455 (noticeTimeExpired defaultStillUnremedied : Bool) : Bool :=
  noticeTimeExpired && defaultStillUnremedied

def defaultReportSufficient455 (statesRemainingDefault givesReasonsForOrAgainstDissolution
    attachesApplicableObservations sentToMinisterAndFederation : Bool) : Bool :=
  statesRemainingDefault && givesReasonsForOrAgainstDissolution &&
    attachesApplicableObservations && sentToMinisterAndFederation

def revivalRequestAvailable456 (interestedPerson dissolutionOrderedByMinister
    withinThreeYearsOfDissolution : Bool) : Bool :=
  interestedPerson && dissolutionOrderedByMinister && withinThreeYearsOfDissolution

def liquidationNoticeSufficient457 (mentionsLiquidationOfApplicableFunds claimsAddressIncluded
    includesApplicableDesignatedLiquidatorNameAndAddress : Bool) : Bool :=
  mentionsLiquidationOfApplicableFunds && claimsAddressIncluded &&
    includesApplicableDesignatedLiquidatorNameAndAddress

def liquidationReportSufficient458 (daysFromEndOfAppointmentBasedThreeMonthPeriod : Nat)
    (summaryOfActivities receiptsAndExpenses periodEndAssetsAndLiabilitiesOfFederationAndFunds :
      Bool) : Bool :=
  daysFromEndOfAppointmentBasedThreeMonthPeriod <= 7 && summaryOfActivities &&
    receiptsAndExpenses && periodEndAssetsAndLiabilitiesOfFederationAndFunds

inductive ClaimType459 where
  | liquidationCostsAndFees
  | paidStaffSalaryAndWages
  | other

def preferredRank459 : ClaimType459 → Option Nat
  | .liquidationCostsAndFees => some 1
  | .paidStaffSalaryAndWages => some 2
  | .other => none

def preferredSalaryMonths459 (unpaidMonths : Nat) : Nat :=
  min 3 unpaidMonths

inductive BalanceKind460 where
  | federationOrInvestmentFund
  | guaranteeFund

def distributionEligible460 (memberCompany auxiliaryCompany : Bool) : BalanceKind460 → Bool
  | .federationOrInvestmentFund => memberCompany || auxiliaryCompany
  | .guaranteeFund => memberCompany

/-- Check proportional allocation in common monetary units, before any rounding. -/
def exactContributionShare460 (balance distribution contribution totalContributions : Nat) : Bool :=
  totalContributions > 0 && contribution <= totalContributions &&
    distribution * totalContributions == balance * contribution

end QuebecLaw.Insurers.FederationSupervisionAndLiquidation
