namespace QuebecLaw.Persons

def article321_directorMandataryDuties
    (treatedAsMandatary meetsLegalAndInstrumentObligations actsWithinConferredPowers : Prop) : Prop :=
  treatedAsMandatary ∧ meetsLegalAndInstrumentObligations ∧ actsWithinConferredPowers

def article322_directorConductRequired
    (prudence diligence honesty loyalty actsInLegalPersonsInterest : Prop) : Prop :=
  prudence ∧ diligence ∧ honesty ∧ loyalty ∧ actsInLegalPersonsInterest

def article323_minglingProhibited (minglesOwnAndLegalPersonsProperty : Prop) : Prop :=
  minglesOwnAndLegalPersonsProperty

def article323_profitableUseProhibited
    (usesLegalPersonsPropertyOrOfficeInformation forOwnOrThirdPersonProfit membersAuthorize : Prop) :
    Prop :=
  usesLegalPersonsPropertyOrOfficeInformation ∧ forOwnOrThirdPersonProfit ∧ ¬ membersAuthorize

def article324_conflictAvoidanceRequired (avoidsPersonalInterestDutyConflict : Prop) : Prop :=
  avoidsPersonalInterestDutyConflict

def article324_disclosureRequired
    (potentiallyConflictingEnterpriseOrAssociationInterest rightAgainstLegalPerson
      disclosedToLegalPerson particularsApplicable natureAndValueIndicated
      recordedInMinutesOrEquivalent : Prop) : Prop :=
  (potentiallyConflictingEnterpriseOrAssociationInterest ∨ rightAgainstLegalPerson) →
    disclosedToLegalPerson ∧ (particularsApplicable → natureAndValueIndicated) ∧
      recordedInMinutesOrEquivalent

inductive DirectorRelatedTransaction where
  | directAcquisitionInAdministeredProperty | indirectAcquisitionInAdministeredProperty
  | contractWithLegalPerson

def article325_transactionContemplated (_transaction : DirectorRelatedTransaction) : Prop := True

def article325_noticeRequirements (_transaction : DirectorRelatedTransaction)
    (noticeGivenImmediately rightsAcquired natureAndValueOfAcquiredRightsIndicated
      minutesEntryRequested : Prop) : Prop :=
  noticeGivenImmediately ∧ (rightsAcquired → natureAndValueOfAcquiredRightsIndicated) ∧
    minutesEntryRequested

def article325_abstentionRequirement (coveredMatter necessity remunerationOrEmploymentConditions
    abstainedFromDiscussionAndVote : Prop) : Prop :=
  coveredMatter → ¬ necessity → ¬ remunerationOrEmploymentConditions →
    abstainedFromDiscussionAndVote

def article326_reliefPrerequisites
    (correctAndPromptDisclosureMade applicantIsLegalPersonOrMember suedWithinYearOfKnowledge : Prop) :
    Prop :=
  ¬ correctAndPromptDisclosureMade ∧ applicantIsLegalPersonOrMember ∧ suedWithinYearOfKnowledge

inductive DirectorDisclosureRemedy where
  | annulAct | orderAccountingAndRemittance | otherMeasure

def article326_remedyAvailable (prerequisitesSatisfied : Prop)
    (_remedy : DirectorDisclosureRemedy) : Prop :=
  prerequisitesSatisfied

def article327_disqualified (minor adultUnderTutorship adultUnderProtectionMandate bankrupt
    courtProhibited qualifyingNonprofitAssociationWithRelevantObjects : Prop) : Prop :=
  bankrupt ∨ courtProhibited ∨
    ((minor ∨ adultUnderTutorship ∨ adultUnderProtectionMandate) ∧
      ¬ qualifyingNonprofitAssociationWithRelevantObjects)

def article328_annulmentOnSoleGroundBarred
    (actOfDirectorOrSeniorOfficer soleGroundDisqualificationOrIrregularDesignation : Prop) : Prop :=
  actOfDirectorOrSeniorOfficer ∧ soleGroundDisqualificationOrIrregularDesignation

def article329_disqualificationOrderGround
    (interestedApplicant relatedIndictableFraudOrDishonestyConviction
      repeatedLegalPersonLawViolations repeatedDirectorDutyFailures : Prop) : Prop :=
  interestedApplicant ∧ (relatedIndictableFraudOrDishonestyConviction ∨
    repeatedLegalPersonLawViolations ∨ repeatedDirectorDutyFailures)

def article330_prohibitionWithinLimit (fiveYearsAfterLatestAct prohibitionEnd : Nat) : Prop :=
  prohibitionEnd ≤ fiveYearsAfterLatestAct

def article330_courtMayLift (personConcernedApplied : Prop) : Prop := personConcernedApplied

structure PreconstitutionAppearance where
  publiclyAppearedLegalPerson : Prop
  continuouslyAppearedLegalPerson : Prop
  unequivocallyHadAllAppearances : Prop
  actedAsSuchTowardMembers : Prop
  actedAsSuchTowardThirdPersons : Prop

def article331_retroactivePersonalityPrerequisites
    (appearanceBeforeConstitution : PreconstitutionAppearance)
    (originalSupervisingAuthorityConsentedBeforeApplication : Prop) : Prop :=
  appearanceBeforeConstitution.publiclyAppearedLegalPerson ∧
    appearanceBeforeConstitution.continuouslyAppearedLegalPerson ∧
    appearanceBeforeConstitution.unequivocallyHadAllAppearances ∧
    appearanceBeforeConstitution.actedAsSuchTowardMembers ∧
    appearanceBeforeConstitution.actedAsSuchTowardThirdPersons ∧
    originalSupervisingAuthorityConsentedBeforeApplication

def article332_mayIntervene (interested : Prop) : Prop := interested

def article332_mayContest (interested fraudOnApplicantsRights : Prop) : Prop :=
  interested ∧ fraudOnApplicantsRights

def article333_personalityEffective (judgmentIndicatedDate date : Nat) : Prop :=
  judgmentIndicatedDate ≤ date

def article333_preservesExistingRightsAndObligations
    (rightsAndObligationsAtIndicatedDateUnaltered : Prop) : Prop :=
  rightsAndObligationsAtIndicatedDateUnaltered

def article333_noticeRequirements
    (clerkPromptlySentCopyToConstitutingAuthority authorityPublishedNoticeInGazette : Prop) :
    Prop :=
  clerkPromptlySentCopyToConstitutingAuthority ∧ authorityPublishedNoticeInGazette

def article334_chapterApplies
    (formGovernedByOtherCodeTitle governingActProvidesForChapter
      governingActSpecifiesNoOtherFunctioningDissolutionOrLiquidationRules : Prop) : Prop :=
  formGovernedByOtherCodeTitle ∨ governingActProvidesForChapter ∨
    governingActSpecifiesNoOtherFunctioningDissolutionOrLiquidationRules

def article334_bylawDerogationAllowed
    (madeInBylaws concernsFunctioningRules protectsMembersRights : Prop) : Prop :=
  madeInBylaws ∧ concernsFunctioningRules ∧ protectsMembersRights

end QuebecLaw.Persons
