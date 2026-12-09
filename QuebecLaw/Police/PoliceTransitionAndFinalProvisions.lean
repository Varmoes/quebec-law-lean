namespace QuebecLaw.Police

def section353_1MunicipalityWithinTransition (population : Nat)
    (localMunicipality metropolitanCommunityOrCensusMetropolitanArea
      servedByMunicipalForceOnJune21_2001 : Bool) : Bool :=
  decide (population < 50000) && localMunicipality &&
    !metropolitanCommunityOrCensusMetropolitanArea && servedByMunicipalForceOnJune21_2001

def section353_1MayKeepOwnPoliceForce (hadOwnForce providesLevelOneByJune1_2002 : Bool) : Bool :=
  hadOwnForce && providesLevelOneByJune1_2002

def section353_1MunicipalServiceAgreementContinues
    (providerKeepsForce recipientWithdrawsForSurete : Bool) : Bool :=
  providerKeepsForce && !recipientWithdrawsForSurete

def section353_1MunicipalServiceAgreementTerminatesByLaw
    (providerElectsSurete : Bool) : Bool :=
  providerElectsSurete

def section353_1IntermunicipalBoardContinues (unanimousContraryDecision : Bool) : Bool :=
  !unanimousContraryDecision

def section353_1ExternalBoardAgreementTerminatesByLaw (boardDissolved : Bool) : Bool :=
  boardDissolved

def section353_1ExternalBoardAgreementContinues
    (boardContinues recipientWithdrawsForSurete : Bool) : Bool :=
  boardContinues && !recipientWithdrawsForSurete

def section353_1BoardPartyMayElectSurete (otherAgreementPartiesConsent : Bool) : Bool :=
  otherAgreementPartiesConsent

def section353_1AgglomerationSharingComplies
    (scheduleFAgglomeration oneServedByMunicipalForceOnJune21_2001
      section71TermsMet requiredLevelByJune1_2002 allMunicipalitiesParticipate
      ministerAllowedSubsetWithConditionsMet : Bool) : Bool :=
  scheduleFAgglomeration && oneServedByMunicipalForceOnJune21_2001 && section71TermsMet &&
    requiredLevelByJune1_2002 && (allMunicipalitiesParticipate || ministerAllowedSubsetWithConditionsMet)

def section353_1OrganizationPlanComplies
    (demonstratesCompliance submittedForMinisterApproval : Bool) (daysSinceGazettePublication : Nat) :
    Bool :=
  demonstratesCompliance && submittedForMinisterApproval && decide (daysSinceGazettePublication ≤ 30)

def section353_1DeemedToElectSurete (initiallyElectedMunicipalForce planRequirementsMet : Bool) :
    Bool :=
  initiallyElectedMunicipalForce && !planRequirementsMet

def section353_2ExtendedDeadlineClass
    (resultedFromMerger coveredBySection71ParagraphOne : Bool) (populationOnJune1_2002 : Nat) :
    Bool :=
  resultedFromMerger && coveredBySection71ParagraphOne && decide (100000 ≤ populationOnJune1_2002)

/-- The dates are YYYYMMDD, in order of plan submission and provision of required services. -/
def section353_2DeadlineDates (extendedDeadlineClass : Bool) : Nat × Nat :=
  if extendedDeadlineClass then (20020701, 20030101) else (20020101, 20020601)

def section353_2MinisterMaySetSharingTerms (municipalitySubjectToRequirement failedToMeetIt : Bool) :
    Bool :=
  municipalitySubjectToRequirement && failedToMeetIt

def section353_3BecomesSureteMember
    (forceAbolishedBecauseSureteAssumesTerritory permanentlyAppointed holdsManagerialPost
      refusedTransfer : Bool) (age : Nat) : Bool :=
  forceAbolishedBecauseSureteAssumesTerritory && (permanentlyAppointed || holdsManagerialPost) &&
    !refusedTransfer && decide (age < 65)

def section353_3QualifiesForAuxiliaryTransfer
    (forceAbolishedBecauseSureteAssumesTerritory permanentlyAppointed refusedTransfer : Bool) :
    Bool :=
  forceAbolishedBecauseSureteAssumesTerritory && !permanentlyAppointed && !refusedTransfer

def section353_3ReclassificationRequired (transferredAsSureteMember : Bool) : Bool :=
  transferredAsSureteMember

def section353_3ProtectedPay (priorPay applicableSureteScale : Nat) : Nat :=
  max priorPay applicableSureteScale

def section353_3EmploymentConditionsUseRecognizedSeniority (transferredAsSureteMember : Bool) :
    Bool :=
  transferredAsSureteMember

def section353_3TransferMustAccountForExistingStaffingResponsibilityAndManagerialPosts : Bool :=
  true

/-- These quantities are for pension eligibility only. Apply the hour cap per year. -/
def section353_4EligibilityService (transferredUnderSection353_3 employerContributed : Bool)
    (permanentYears nonPermanentHours annualHoursCap : Nat) : Nat × Nat :=
  if transferredUnderSection353_3 then
    (permanentYears, if employerContributed then min nonPermanentHours annualHoursCap else 0)
  else (0, 0)

inductive PoliceTransferRetirementText where
  | french
  | english

def section353_4WordingSupportsRequiredRetirementAtAge (wording : PoliceTransferRetirementText)
    (transferredUnderSection353_3 : Bool) (age : Nat) : Bool :=
  transferredUnderSection353_3 && match wording with
  | .french => decide (age == 65)
  | .english => false

def section353_4ProtectedFromRequiredRetirementBeforeAge65 (transferredUnderSection353_3 : Bool)
    (age : Nat) : Bool :=
  transferredUnderSection353_3 && decide (age < 65)

def section353_5TransferAgreementRequiredBeforeAbolition
    (coveredPersonParticipatesInPensionPlan definedContributionPlan : Bool) : Bool :=
  coveredPersonParticipatesInPensionPlan && !definedContributionPlan

def section353_5CommissionMayMakeTransferAgreement (governmentAuthorized : Bool) : Bool :=
  governmentAuthorized

def section353_5GroupAgreementTermsApply (coveredPersonWithSameEmployer
    individualOptedForOtherPlanUnderSection98 : Bool) : Bool :=
  coveredPersonWithSameEmployer && !individualOptedForOtherPlanUnderSection98

def section353_6ConcurrentPensionAndPayBarred
    (becameSureteMemberUnderSection353_3 simultaneouslyReceivesSuretePay
      receivesSureteOrFormerMunicipalPlanPension : Bool) : Bool :=
  becameSureteMemberUnderSection353_3 && simultaneouslyReceivesSuretePay &&
    receivesSureteOrFormerMunicipalPlanPension

def section353_6RegulationMaySpecifyConcurrentReceiptAndNoncomplianceTerms : Bool := true

structure MunicipalPoliceCivilianTransferFacts where
  permanentMunicipalNonPolicePositionAtAbolition : Bool
  functionsNecessaryToAbolishedForce : Bool
  sureteAssumedTerritory : Bool
  treasuryBoardDecisionCoversEmployeeAndConditionsMet : Bool

def section353_7BecomesQuebecEmployeeDeemedAppointedUnderPublicServiceAct
    (facts : MunicipalPoliceCivilianTransferFacts) : Bool :=
  facts.permanentMunicipalNonPolicePositionAtAbolition && facts.functionsNecessaryToAbolishedForce &&
    facts.sureteAssumedTerritory && facts.treasuryBoardDecisionCoversEmployeeAndConditionsMet

def section353_7TreasuryBoardMaySetEmploymentConditions (transferredEmployee : Bool) : Bool :=
  transferredEmployee

def section353_8SureteOfficerMayRequestIntegration
    (positionAffectedByMunicipalForceTakingOverOrdinaryTerritory : Bool) : Bool :=
  positionAffectedByMunicipalForceTakingOverOrdinaryTerritory

def section353_8IntegrationRequiredBeforeHiring (qualifiedSureteOfficerRequested : Bool) : Bool :=
  qualifiedSureteOfficerRequested

inductive AbolishedMunicipalPoliceTransferSubject where
  | policeRecordDocumentOrArchive
  | pendingInvestigationOrOtherPoliceMatter

def section353_9SubjectTransfersToReplacementForce (_subject : AbolishedMunicipalPoliceTransferSubject)
    (municipalForceAbolished : Bool) : Bool :=
  municipalForceAbolished

def section353_10FirstSection77CostRegulationExemptFromSection8Publication : Bool := true

def section353_10CostRegulationCommencement (gazettePublicationDay : Nat)
    (laterDayFixed : Option Nat) : Nat :=
  max gazettePublicationDay (laterDayFixed.getD gazettePublicationDay)

inductive PoliceAmendableSchedule where
  | scheduleE
  | scheduleF

def section353_11MayAmendScheduleByGovernmentOrder (_schedule : PoliceAmendableSchedule)
    (amendmentNeeded : Bool) : Bool :=
  amendmentNeeded

def section353_12Section81RegulationCommencementDay : Nat := 20080724

def section353_12ScheduleGLevelsApply (day : Nat) : Bool :=
  decide (day < section353_12Section81RegulationCommencementDay)

def section353_12PlanComplies
    (withinYearOfCommencement submittedForMinisterApproval showsRequiredServicesProvided : Bool) :
    Bool :=
  withinYearOfCommencement && submittedForMinisterApproval && showsRequiredServicesProvided

inductive PoliceReferenceRecipient where
  | surete
  | montrealPolice
  | municipalPolice
  | specializedPolice
  | indigenousPoliceUnderTitleTwoChapterOneDivisionFour
  | naskapiPolice
  | creeRegionalPolice
  | kativikPolice
  | specialConstable

def section354GeneralTermMayRefer (_recipient : PoliceReferenceRecipient)
    (contextIndicatesOtherwise withinRespectiveLegalAuthority : Bool) : Bool :=
  !contextIndicatesOtherwise && withinRespectiveLegalAuthority

def section354MunicipalProvisionExtends (recipient : PoliceReferenceRecipient)
    (contextIndicatesOtherwise : Bool) : Bool :=
  !contextIndicatesOtherwise && match recipient with
  | .montrealPolice | .indigenousPoliceUnderTitleTwoChapterOneDivisionFour | .naskapiPolice |
      .creeRegionalPolice | .kativikPolice => true
  | _ => false

def section354CreeReferencePresumedToMeanVillageForces (regionalForceEstablished : Bool) : Bool :=
  !regionalForceEstablished

inductive PoliceRoleSubstitutionSubject where
  | sureteDirectorGeneral
  | specializedForceDirector
  | municipalForceDirector
  | otherForceDirector
  | specialConstableActingAsAuthorityUnderSection107ParagraphOne
  | highwayControllerOrTheirSupervisorComplaintUnderTitleFourChapterOne

inductive PoliceRoleSubstitute where
  | minister
  | municipalDirectorGeneral
  | employer
  deriving DecidableEq

def section354_1RoleSubstitute (subject : PoliceRoleSubstitutionSubject) : PoliceRoleSubstitute :=
  match subject with
  | .sureteDirectorGeneral | .specializedForceDirector => .minister
  | .municipalForceDirector => .municipalDirectorGeneral
  | _ => .employer

def section355ActPreservesProvisionalReliefAuthority
    (employerOrDirectorActing reasonableGroundsOfEthicsBreach
      indictableOrPenalOffenceOrGrossFaultLikelyToCompromiseDuties : Bool) : Bool :=
  employerOrDirectorActing && reasonableGroundsOfEthicsBreach &&
    indictableOrPenalOffenceOrGrossFaultLikelyToCompromiseDuties

def section355RightToContestDecisionPreserved : Bool := true

def section356PublicSecurityMinisterAdministers : Bool := true

end QuebecLaw.Police
