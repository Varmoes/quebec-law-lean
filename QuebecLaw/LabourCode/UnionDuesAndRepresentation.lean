namespace QuebecLaw.LabourCode

def section47DuesWithheld (memberOfCertifiedAssociation inCertifiedBargainingUnit : Bool)
    (principalDues optionalDuesAuthorized : Nat) : Nat :=
  if memberOfCertifiedAssociation || inCertifiedBargainingUnit then principalDues + optionalDuesAuthorized
  else 0

def section47RemittanceCompliant (remittedMonthly statementOfAmountsAndNamesIncluded : Bool) :
    Bool :=
  remittedMonthly && statementOfAmountsAndNamesIncluded

inductive Section47_0_1Activity where
  | qualifyingLegalChallengeOrContribution (representationInApplyingEmployeeAgreementOrEquivalent
      invokedAsDefence : Bool)
  | advertisingOrSocialMovement (campaignIntendedForMembers matterPartisanChallengeOrUnrelated
      charitableOrFormationOrManagementException : Bool)
  | other
  deriving Repr, DecidableEq

def section47_0_1ActivityCovered : Section47_0_1Activity → Bool
  | .qualifyingLegalChallengeOrContribution representation defence => !representation && !defence
  | .advertisingOrSocialMovement memberCampaign subject exception =>
      !memberCampaign && subject && !exception
  | .other => false

def section47_0_1OnlyOptionalDuesAllowed (financedByUnionDues : Bool)
    (activity : Section47_0_1Activity) : Bool :=
  financedByUnionDues && section47_0_1ActivityCovered activity

structure Section47_0_2Presentation where
  annualMeetingPresentationMadeToMembers : Bool
  optionalDuesAndAllocationsDisclosed : Bool
  applicableAffiliationPaymentAndPrincipalOptionalBreakdownDisclosed : Bool
  summaryAndVoteInstructionsAvailableToUnitByMeetingDateForAtLeastOneYear : Bool
  deriving Repr

def section47_0_2PresentationCompliant (facts : Section47_0_2Presentation) : Bool :=
  facts.annualMeetingPresentationMadeToMembers && facts.optionalDuesAndAllocationsDisclosed &&
    facts.applicableAffiliationPaymentAndPrincipalOptionalBreakdownDisclosed &&
    facts.summaryAndVoteInstructionsAvailableToUnitByMeetingDateForAtLeastOneYear

def section47_0_2VoterInformationRequired (employeeWishesToVote : Bool) : Bool := employeeWishesToVote

def section47_0_3OptionalDuesAuthorized (annualSecretBallot : Bool)
    (daysAfterPresentation votingHours votesFor votesCastByEligibleEmployees : Nat) : Bool :=
  annualSecretBallot && decide (daysAfterPresentation ≤ 30 ∧ 12 ≤ votingHours ∧
    votesFor ≤ votesCastByEligibleEmployees ∧ votesCastByEligibleEmployees < 2 * votesFor)

def section47_0_3EffectFromPresentationForAllUnitEmployees (authorized : Bool)
    (presentationDate : Date) : Option Date :=
  if authorized then some presentationDate else none

def section47_0_4PrincipalDuesExpenditureProhibited (actorCertifiedAssociationOrAffiliate
    fundedUsingPrincipalDues : Bool) (activity : Section47_0_1Activity) : Bool :=
  actorCertifiedAssociationOrAffiliate && fundedUsingPrincipalDues &&
    section47_0_1ActivityCovered activity

def section47_0_5OnlyChapterIXApplies (noncomplianceWith47_0_1Through4 : Bool) : Bool :=
  noncomplianceWith47_0_1Through4

inductive Section47_1Assurance where
  | noRequiredEngagementUnderThisSection
  | reviewWithGAAP
  | auditWithGAAP
  deriving Repr, DecidableEq

def section47_1AssociationAssurance (annualUnionDuesInCents : Nat) : Section47_1Assurance :=
  if annualUnionDuesInCents > 50000000 then .auditWithGAAP
  else if annualUnionDuesInCents ≥ 25000000 then .reviewWithGAAP
  else .noRequiredEngagementUnderThisSection

def section47_1AffiliateAssurance : Section47_1Assurance := .auditWithGAAP

def section47_1AssociationStatementsCompliance (preparedAnnually presentedAtMemberMeeting
    freeCopyOnRequestToUnitEmployee freeAccessToAllUnitEmployees : Bool) : Bool :=
  preparedAnnually && presentedAtMemberMeeting && freeCopyOnRequestToUnitEmployee &&
    freeAccessToAllUnitEmployees

def section47_1AffiliateStatementsCompliance (preparedAnnuallyWithGAAPAndAudited
    freeCopyOnRequestForMemberOfAffiliatedAssociation freeAccessToAllApplicableUnitEmployees :
    Bool) : Bool :=
  preparedAnnuallyWithGAAPAndAudited && freeCopyOnRequestForMemberOfAffiliatedAssociation &&
    freeAccessToAllApplicableUnitEmployees

inductive Section47_1_1ReportingBody where
  | certifiedAssociation (annualUnionDuesInCents : Nat)
  | affiliate
  deriving Repr, DecidableEq

def section47_1_1ExpenseMustBeIndividuallyListed (body : Section47_1_1ReportingBody)
    (expenseOutsideParagraph4And5 : Bool) (amountInCents : Nat) : Bool :=
  expenseOutsideParagraph4And5 &&
    match body with
    | .certifiedAssociation dues =>
        if dues ≤ 50000000 then decide (500000 < amountInCents)
        else decide (1000000 < amountInCents)
    | .affiliate => decide (2500000 < amountInCents)

structure Section47_1_1AssociationReport where
  annualPreviousFiscalYearReportProducedAndPresentedAtMemberMeeting : Bool
  duesAndSpecificDeductionsDisclosed : Bool
  annualRemittanceAffiliationDuesAndOptionalPortionsDisclosed : Bool
  leadershipNamesTitlesCompensationAndBenefitsDisclosed : Bool
  leadershipAndOtherExpenseTotalsDisclosed : Bool
  optionalDuesActivitiesAndExpenseBreakdownDisclosed : Bool
  qualifyingOtherExpenseItemsAndObjectsListed : Bool
  otherInformationDeemedUsefulIncluded : Bool
  freeCopyOnRequestAndFreeAccessForUnitEmployees : Bool
  deriving Repr

def section47_1_1AssociationReportCompliant (facts : Section47_1_1AssociationReport) : Bool :=
  facts.annualPreviousFiscalYearReportProducedAndPresentedAtMemberMeeting &&
    facts.duesAndSpecificDeductionsDisclosed &&
    facts.annualRemittanceAffiliationDuesAndOptionalPortionsDisclosed &&
    facts.leadershipNamesTitlesCompensationAndBenefitsDisclosed &&
    facts.leadershipAndOtherExpenseTotalsDisclosed && facts.optionalDuesActivitiesAndExpenseBreakdownDisclosed &&
    facts.qualifyingOtherExpenseItemsAndObjectsListed && facts.otherInformationDeemedUsefulIncluded &&
    facts.freeCopyOnRequestAndFreeAccessForUnitEmployees

def section47_1_1AffiliateReportCompliant (previousFiscalYearReportProducedAnnually
    freeCopyToAffiliatedAssociationMemberOnRequest freeAccessToAffiliatedUnitEmployees : Bool) :
    Bool :=
  previousFiscalYearReportProducedAnnually && freeCopyToAffiliatedAssociationMemberOnRequest &&
    freeAccessToAffiliatedUnitEmployees

def section47_1_2OnlyChapterIXApplies (noncomplianceWith47_1Or47_1_1 : Bool) : Bool :=
  noncomplianceWith47_1Or47_1_1

def section47_1_3AssociationMustPublish (duringAnnualPresentation : Bool)
    (votesFor votesCastByEligibleUnitMembers : Nat) : Bool :=
  duringAnnualPresentation && decide (votesFor ≤ votesCastByEligibleUnitMembers ∧
    votesCastByEligibleUnitMembers < 2 * votesFor)

def section47_1_3AffiliateMustDecideAnnually (isAffiliatedUnionFederationOrConfederation : Bool) :
    Bool :=
  isAffiliatedUnionFederationOrConfederation

def section47_2DutyBreached (employeeInRepresentedUnit _associationMember
    badFaith arbitrariness discrimination seriousNegligence : Bool) : Bool :=
  employeeInRepresentedUnit && (badFaith || arbitrariness || discrimination || seriousNegligence)

def section47_3TribunalComplaintAndWrittenReferralRequestRequired
    (dismissalDisciplineOrClaimedPsychologicalHarassment believesRelatedBreachOf47_2
    wishesToRelyOn47_2 : Bool) : Bool :=
  dismissalDisciplineOrClaimedPsychologicalHarassment && believesRelatedBreachOf47_2 &&
    wishesToRelyOn47_2

def section47_5ComplaintTimely (withinSixMonthsOfAwareness : Bool) : Bool :=
  withinSixMonthsOfAwareness

def section47_5ReferralAvailable (tribunalFindsBreachOf47_2 : Bool) : Bool :=
  tribunalFindsBreachOf47_2

def section47_5GrievanceAndCostsRulesApply (referralAuthorized : Bool) : Bool :=
  referralAuthorized

def section47_5OtherOrderAvailable (tribunalConsidersNecessary : Bool) : Bool :=
  tribunalConsidersNecessary

def section47_6EmployerObjectionBarApplies (claimReferredUnder47_5
    objectionConcernsAssociationFailureToObserveAgreementGrievanceProcedureOrPeriods : Bool) :
    Bool :=
  claimReferredUnder47_5 &&
    objectionConcernsAssociationFailureToObserveAgreementGrievanceProcedureOrPeriods

end QuebecLaw.LabourCode
