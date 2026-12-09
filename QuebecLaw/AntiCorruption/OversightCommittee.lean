namespace QuebecLaw.AntiCorruption

def section35_1PenalProceedingWithinLimitation
    (withinThreeYearsOfProsecutorKnowledge noMoreThanSevenYearsAfterOffence : Bool) : Bool :=
  withinThreeYearsOfProsecutorKnowledge && noMoreThanSevenYearsAfterOffence

def section35_2OversightCommitteeName : String :=
  "Comité de surveillance des activités de l’Unité permanente anticorruption"

inductive OversightOpinionSubject where
  | administrationOfUnitPenalOrCriminalInvestigations
  | followUpOfDisclosureToCommissioner (underPenalOrCriminalInvestigationOrProceeding : Bool)
  | commissionersAnnualManagementReport
  | otherMatterRelatingToUnitActivities
  | outsideMandate

def section35_3OpinionWithinMandate : OversightOpinionSubject → Bool
  | .followUpOfDisclosureToCommissioner underInvestigationOrProceeding =>
    !underInvestigationOrProceeding
  | .outsideMandate => false
  | _ => true

def section35_3OpinionComplies
    (withinMandate necessaryVerificationAndExaminationPerformed committeeDeterminedTimingAndMethod :
      Bool) : Bool :=
  withinMandate && necessaryVerificationAndExaminationPerformed && committeeDeterminedTimingAndMethod

def section35_3OpinionRequiredOnMinisterRequest
    (ministerRequested matterWithinCommitteeJurisdiction : Bool) : Bool :=
  ministerRequested && matterWithinCommitteeJurisdiction

def section35_3RecommendationsPermitted (committeeConsidersAppropriate : Bool) : Bool :=
  committeeConsidersAppropriate

def section35_4ActionPermitted
    (interferesWithUnitInvestigationOrResultingProceeding compromisesRecognizedPrivilege
      requestsOrAcceptsInformationThatCouldCompromisePeaceOfficerIndependence : Bool) : Bool :=
  !(interferesWithUnitInvestigationOrResultingProceeding || compromisesRecognizedPrivilege ||
    requestsOrAcceptsInformationThatCouldCompromisePeaceOfficerIndependence)

def section35_5PublicReleaseComplies (madePublic consultedProsecutionDirectorBeforehand
    compliesWithSection35_4 : Bool) : Bool :=
  madePublic && consultedProsecutionDirectorBeforehand && compliesWithSection35_4

def section35_5CommunicationToAuthoritiesPermitted
    (committeeConsidersMatterWithinRecipientsJurisdiction : Bool) : Bool :=
  committeeConsidersMatterWithinRecipientsJurisdiction

inductive OversightExamination where
  | personWithinUnit (concernsUnitActivities : Bool)
  | documentBookRegisterOrAccount (likelyContainsInformationRelevantToMandate : Bool)
  | other

def section35_6ExaminationPermitted (committeeOrDesignatedPerson forMandate
    agreedProceduresWithCommissioner compliesWithOversightLimits : Bool)
    (examination : OversightExamination) : Bool :=
  committeeOrDesignatedPerson && forMandate && agreedProceduresWithCommissioner &&
    compliesWithOversightLimits &&
    match examination with
    | .personWithinUnit concernsUnitActivities => concernsUnitActivities
    | .documentBookRegisterOrAccount relevant => relevant
    | .other => false

def section35_6NotesOrCopiesPermitted (documentExaminationAuthorized : Bool) : Bool :=
  documentExaminationAuthorized

def section35_6RecordsProductionAndFacilitationRequired
    (custodyPossessionOrControl requiredByCommitteeOrDesignatedPerson : Bool) : Bool :=
  custodyPossessionOrControl && requiredByCommitteeOrDesignatedPerson

def section35_6IdentificationComplies
    (requested producedIdentification showedAuthorizationWhereApplicable : Bool) : Bool :=
  !requested || (producedIdentification && showedAuthorizationWhereApplicable)

inductive OversightDirectInterference where
  | hindersOrAttemptsToHinderWork
  | misleadsByConcealmentOrMisrepresentation
  | refusesInformation
  | other
  deriving DecidableEq

def section35_7DirectOffence (memberOrDesignatedPersonExercisingFunctions : Bool)
    (conduct : OversightDirectInterference) : Bool :=
  memberOrDesignatedPersonExercisingFunctions && decide (conduct ≠ .other)

def section35_7SecondaryOffence
    (helpsDirectOffenceByActOrOmission inducesDirectOffenceByEncouragementAdviceConsentAuthorizationOrOrder :
      Bool) : Bool :=
  helpsDirectOffenceByActOrOmission || inducesDirectOffenceByEncouragementAdviceConsentAuthorizationOrOrder

structure OversightFineRange where
  minimum : Nat
  maximum : Nat
  deriving DecidableEq

def section35_7Fine (offenceEstablished naturalPerson subsequentOffence : Bool) :
    Option OversightFineRange :=
  if offenceEstablished then
    let multiplier := if subsequentOffence then 2 else 1
    some (if naturalPerson then ⟨5000 * multiplier, 30000 * multiplier⟩
      else ⟨15000 * multiplier, 100000 * multiplier⟩)
  else none

def assemblyTwoThirdsApproval (votesFor assemblyMembers : Nat) : Bool :=
  decide (0 < assemblyMembers ∧ votesFor ≤ assemblyMembers ∧ 2 * assemblyMembers ≤ 3 * votesFor)

def section35_8CommitteeCompositionComplies (members : Nat) (chairIncluded : Bool) : Bool :=
  decide (members = 3) && chairIncluded

def section35_8AppointmentComplies (nationalAssemblyAppointed onPrimeMinistersMotion : Bool)
    (votesFor assemblyMembers : Nat) : Bool :=
  nationalAssemblyAppointed && onPrimeMinistersMotion && assemblyTwoThirdsApproval votesFor assemblyMembers

def section35_9ConvictionDisqualifies
    (convictedAnywhere criminalCodeOffence section183OffenceUnderListedAct
      offenceRelatedToEmployment pardonObtained : Bool) : Bool :=
  convictedAnywhere && (criminalCodeOffence || section183OffenceUnderListedAct) &&
    offenceRelatedToEmployment && !pardonObtained

def section35_9MinimumQualification (goodMoralCharacter anyDisqualifyingConviction : Bool) : Bool :=
  goodMoralCharacter && !anyDisqualifyingConviction

def section35_10SelectionPanelComplies
    (ministerFormed deputyMinisterOfPublicSecurityOrRepresentative advocateRecommendedByBatonnier
      relevantAssociateOrFullProfessorAtQuebecUniversity : Bool) : Bool :=
  ministerFormed && deputyMinisterOfPublicSecurityOrRepresentative && advocateRecommendedByBatonnier &&
    relevantAssociateOrFullProfessorAtQuebecUniversity

def section35_10CandidateMayBeSelected (declaredQualifiedBySelectionCommitteeAndOnList : Bool) :
    Bool :=
  declaredQualifiedBySelectionCommitteeAndOnList

def section35_10RequiredCandidateCount (officesToFill : Nat) : Option Nat :=
  if 1 ≤ officesToFill && officesToFill ≤ 3 then some (officesToFill + 2) else none

def section35_10EvaluationAndReportComply
    (promptEvaluationUnderCommitteeCriteriaOnKnowledgeExperienceAndQualifications
      reportPresentedWithoutDelayToPrimeMinister listsOnlyMetAndQualifiedCandidates : Bool) :
    Bool :=
  promptEvaluationUnderCommitteeCriteriaOnKnowledgeExperienceAndQualifications &&
    reportPresentedWithoutDelayToPrimeMinister && listsOnlyMetAndQualifiedCandidates

def section35_10InformationConfidential (concernsCandidatesOrSelectionProceedings : Bool) : Bool :=
  concernsCandidatesOrSelectionProceedings

def section35_10SelectionMemberRemunerationPermitted
    (governmentExceptionAndConditionsSatisfied : Bool) : Bool :=
  governmentExceptionAndConditionsSatisfied

def section35_10SelectionMemberExpenseReimbursementAvailable
    (expenseIncurredInExerciseOfFunctions withinGovernmentConditionsAndExtent : Bool) : Bool :=
  expenseIncurredInExerciseOfFunctions && withinGovernmentConditionsAndExtent

def section35_11TermYears (chair : Bool) : Nat :=
  if chair then 7 else 5

def section35_11ReappointmentPermitted : Bool := false

def section35_11HoldoverAfterExpiry (replaced : Bool) : Bool :=
  !replaced

def section35_11ResignationComplies (writtenNoticeToNationalAssemblyPresident : Bool) : Bool :=
  writtenNoticeToNationalAssemblyPresident

def section35_11DismissalPermitted (nationalAssemblyResolution : Bool)
    (votesFor assemblyMembers : Nat) : Bool :=
  nationalAssemblyResolution && assemblyTwoThirdsApproval votesFor assemblyMembers

def section35_12GovernmentDeterminesPayAndEmploymentConditions : Bool := true

def section35_13MeetingComplies (committeeDeterminedTimeAndInterval inQuebec : Bool) : Bool :=
  committeeDeterminedTimeAndInterval && inQuebec

def section35_13Quorum (chairPresent anotherMemberPresent : Bool) : Bool :=
  chairPresent && anotherMemberPresent

end QuebecLaw.AntiCorruption
