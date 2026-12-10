namespace QuebecLaw.TrustCompanies.ClientProtectionAndTrustAdministration

/-- The model takes authorization of the trust company as a scope assumption. The
caller chooses the controlling actor after resolving the bilingual wording of section 31. -/
def breachAttributed31 (failureToComply companyControlsActor actorIsRelevantController
    performsCompanyObligation : Prop) : Prop :=
  failureToComply ∧ (companyControlsActor ∨ (actorIsRelevantController ∧ performsCompanyObligation))

def affiliateInspectionExtends32 (affiliated authorizedInspectorConsidersNecessary : Prop) : Prop :=
  affiliated ∧ authorizedInspectorConsidersNecessary

def outsourcingMayBeProhibited33 (authorityBelievesEnforcementImpaired writtenNoticeUnderJ3 : Prop)
    (observationDays : Nat) : Prop :=
  authorityBelievesEnforcementImpaired ∧ writtenNoticeUnderJ3 ∧ 15 ≤ observationDays

def practicesSatisfyModeledRequirements34 (sound financialInstitutionActivities
    clienteleTreatedFairly adequateInformation complaintsPolicy complaintsRegister : Prop) : Prop :=
  sound ∧ (financialInstitutionActivities →
    clienteleTreatedFairly ∧ adequateInformation ∧ complaintsPolicy ∧ complaintsRegister)

def demonstrability35 (canDemonstrateSoundBusinessPracticesToAuthority : Prop) : Prop :=
  canDemonstrateSoundBusinessPracticesToAuthority

def policyAndSummary36 (policyDefinesRegisterableComplaint policyProvidesEachFileAndRules
    summaryIncludesBoth summaryOnWebsite summaryDisseminatedAppropriately : Prop) : Prop :=
  policyDefinesRegisterableComplaint ∧ policyProvidesEachFileAndRules ∧ summaryIncludesBoth ∧
    summaryOnWebsite ∧ summaryDisseminatedAppropriately

def registrationNotice37 (elapsedDaysAfterRegistration : Nat)
    (sentToComplainant statesRegistrationDate statesRightToExamination : Prop) : Prop :=
  elapsedDaysAfterRegistration ≤ 10 ∧ sentToComplainant ∧ statesRegistrationDate ∧
    statesRightToExamination

def rightToRequestExamination38 (registered dissatisfiedWithProcess dissatisfiedWithOutcome : Prop) :
    Prop :=
  registered ∧ (dissatisfiedWithProcess ∨ dissatisfiedWithOutcome)

def mustSendFile38 (registered dissatisfiedWithProcess dissatisfiedWithOutcome
    complainantRequested : Prop) : Prop :=
  rightToRequestExamination38 registered dissatisfiedWithProcess dissatisfiedWithOutcome ∧
    complainantRequested

def mustExamine39 (fileSentToAuthority : Prop) : Prop := fileSentToAuthority

def conciliationOrMediationSatisfies39 (partiesConsent partiesConsentToExtension freeOfCharge : Prop)
    (elapsedDaysSinceFirstSession : Nat) : Prop :=
  partiesConsent ∧ freeOfCharge ∧ (elapsedDaysSinceFirstSession ≤ 60 ∨ partiesConsentToExtension)

def inadmissibleSessionCommunications40 (saidOrWrittenAtSession adjudicativeForum
    partiesAgreeOtherwise : Prop) : Prop :=
  saidOrWrittenAtSession ∧ adjudicativeForum ∧ ¬ partiesAgreeOtherwise

def mediatorProtectedFromCompulsion40 (materialsLearnedPreparedOrObtainedInFunction
    adjudicativeForum : Prop) : Prop :=
  materialsLearnedPreparedOrObtainedInFunction ∧ adjudicativeForum

def noRightOfAccess40 (documentInConciliationOrMediationRecord : Prop) : Prop :=
  documentInConciliationOrMediationRecord

def disclosureBarred41 (fileSentToAuthority bySendingCompanyAuthorized : Prop) : Prop :=
  fileSentToAuthority ∧ ¬ bySendingCompanyAuthorized

def reportSatisfies42 (submittedOnSetDate coversSetPeriod concernsPolicy
    includesNumberAndNatureOfRegisteredComplaints : Prop) : Prop :=
  submittedOnSetDate ∧ coversSetPeriod ∧ concernsPolicy ∧ includesNumberAndNatureOfRegisteredComplaints

def investmentOptionsAloneDoNotPrecludeControl43 (nonLifeAnnuity : Prop) : Prop := nonLifeAnnuity

def withdrawalReducesObligations43 (nonLifeAnnuity stipulatedWithdrawal exercisedWithdrawal : Prop) :
    Prop :=
  nonLifeAnnuity ∧ stipulatedWithdrawal ∧ exercisedWithdrawal

def periodicAnnuityAmountSatisfies43 (determinedAtFormation
    determinableFromContractVariablesAndMethod : Prop) : Prop :=
  determinedAtFormation ∨ determinableFromContractVariablesAndMethod

def capitalExemptFromSeizure44 (nonLifeAnnuity capitalHeldByCompany
    qualifyingCivilCodeDesignation : Prop) : Prop :=
  nonLifeAnnuity ∧ capitalHeldByCompany ∧ qualifyingCivilCodeDesignation

def excludedForInstitutionalClient45 (bankOrOtherFinancialInstitution
    firstParagraph34 divisionThree : Prop) : Prop :=
  bankOrOtherFinancialInstitution ∧ ¬ firstParagraph34 ∧ ¬ divisionThree

def managementPractices46 (soundAndPrudent governance compliesWithGoverningLaws assetsMeetDueCommitments
    capitalEnsuresContinuity : Prop) : Prop :=
  soundAndPrudent ∧ governance ∧ compliesWithGoverningLaws ∧ assetsMeetDueCommitments ∧
    capitalEnsuresContinuity

def demonstrability47 (canDemonstrateSoundPrudentManagementToAuthority : Prop) : Prop :=
  canDemonstrateSoundPrudentManagementToAuthority

def insuranceSatisfies48 (coversMisappropriationAndTheft authorityJudgesAmountSufficient : Prop) : Prop :=
  coversMisappropriationAndTheft ∧ authorityJudgesAmountSufficient

def fundPower49 (governedBySecuritiesAct : Prop) : Prop := governedBySecuritiesAct

def canOrderComplianceProgram50 (authorityConsidersCapitalInadequate priorNotice reasonsGiven
    adoptionDeadlineSpecified quebecCompany mayImpedeHomeRegulatorMeasures : Prop)
    (observationDays : Nat) : Prop :=
  authorityConsidersCapitalInadequate ∧ priorNotice ∧ reasonsGiven ∧ adoptionDeadlineSpecified ∧
    10 ≤ observationDays ∧ (quebecCompany ∨ ¬ mayImpedeHomeRegulatorMeasures)

def programContent51 (describesMeasures specifiesDeadlines : Prop) : Prop :=
  describesMeasures ∧ specifiesDeadlines

def mustSubmitForApproval52 (programAdopted : Prop) : Prop := programAdopted

def mustImplement53 (programApproved : Prop) : Prop := programApproved

def mustReport54 (mustImplementProgram authorityRequiresImplementationReport : Prop) : Prop :=
  mustImplementProgram ∧ authorityRequiresImplementationReport

def separateAccounts55 {Administration : Type} (underAdministration separatelyAccounted :
    Administration → Prop) : Prop :=
  ∀ administration, underAdministration administration → separatelyAccounted administration

def mayEstablishTrustUnilaterally56 (resolutionOrOtherUnilateralAct : Prop) : Prop :=
  resolutionOrOtherUnilateralAct

def independentCoTrusteeRequirementWaived56 (trustEstablishedByUnilateralAct
    companyBothSettlorAndTrusteeUnderAct : Prop) : Prop :=
  trustEstablishedByUnilateralAct ∧ companyBothSettlorAndTrusteeUnderAct

def soleNameInvestmentPermitted57 (investmentInSoleNameWithoutCapacityDesignation : Prop) : Prop :=
  investmentInSoleNameWithoutCapacityDesignation

def acquisitionBarred58 (companyBrokers securitiesHeldAsBrokerByCompanyOrAffiliate
    acquisitionForBeneficiary interestDisclosedBeforeBeneficiaryConsent : Prop) : Prop :=
  companyBrokers ∧ securitiesHeldAsBrokerByCompanyOrAffiliate ∧ acquisitionForBeneficiary ∧
    ¬ interestDisclosedBeforeBeneficiaryConsent

inductive RestrictedSecurity59 where
  | ownShares
  | ownDebtJuniorToUnsecuredClaims
  | affiliateCapitalParticipationOrDebt
  | other
  deriving DecidableEq

def investmentOrLoanBarred59 (security : RestrictedSecurity59)
    (investsAdministeredFundsOrLendsAgainstSecurity expresslyPermitted : Prop) : Prop :=
  security ≠ .other ∧ investsAdministeredFundsOrLendsAgainstSecurity ∧ ¬ expresslyPermitted

/-- Supply the share count for an applicable class or the aggregate, using the same basis for
both quantities. This predicate is tested on each applicable basis. -/
def approvalRequired60 (heldForOthersOwnOrAffiliatedLegalPersonShares canVote mayDispose
    voteDispositionOrOfferDecision : Prop) (heldShares totalShares : Nat) : Prop :=
  heldForOthersOwnOrAffiliatedLegalPersonShares ∧ (canVote ∨ mayDispose) ∧
    voteDispositionOrOfferDecision ∧ 0 < totalShares ∧ totalShares ≤ 10 * heldShares

def boardDecisionSatisfies60 (boardApproved minutesStateReasons : Prop) : Prop :=
  boardApproved ∧ minutesStateReasons

end QuebecLaw.TrustCompanies.ClientProtectionAndTrustAdministration
