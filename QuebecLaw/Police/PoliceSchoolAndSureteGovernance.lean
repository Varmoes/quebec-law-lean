namespace QuebecLaw.Police

inductive SchoolProhibitedActivity where
  | operatesCommercialEnterprise
  | acquiresEnterpriseShares
  | grantsLoan
  | givesGift
  | grantsSubsidy
  | actsAsSurety

def section41SchoolActivityProhibited (_activity : SchoolProhibitedActivity) : Bool := true

def section42TuitionPermitted (schoolByLawConditionsMet : Bool) : Bool :=
  schoolByLawConditionsMet

def section42OtherServiceFeesPermitted (ministerAuthorized : Bool) : Bool := ministerAuthorized

inductive SchoolContributionPayer where
  | municipality (hasPoliceForce : Bool)
  | quebecGovernment
  | naskapiVillage
  | creeNationGovernment
  | kativikRegionalGovernment

def section43ContributionRequired (payer : SchoolContributionPayer) : Bool :=
  match payer with
  | .municipality hasPoliceForce => hasPoliceForce
  | .quebecGovernment => true
  | _ => false

inductive GovernmentPolicePayrollCategory where
  | suretePolicePersonnel
  | specializedPoliceForceMember (secondedUnderAntiCorruptionActSection14Paragraph2 : Bool)

def section43GovernmentPayrollIncludes (category : GovernmentPolicePayrollCategory) : Bool :=
  match category with
  | .suretePolicePersonnel => true
  | .specializedPoliceForceMember seconded => !seconded

/-- The contribution rate is in basis points, so one percent is 100. -/
def section43GovernmentContributionTermsComply (schoolRecommended : Bool)
    (rateBasisPoints : Nat) : Bool :=
  schoolRecommended && decide (rateBasisPoints ≤ 100)

def section43ContributionIsEligibleSkillsDevelopmentExpenditure
    (paidUnderSection43 : Bool) : Bool :=
  paidUnderSection43

def section44SchoolFiscalYearEnd : Nat × Nat := (6, 30)

def section45AuditorGeneralAuditRequired (annualAuditDue governmentOrderedAudit : Bool) : Bool :=
  annualAuditDue || governmentOrderedAudit

def section45AuditorReportMustAccompanyStatements : Bool := true

def section46SchoolTransmissionComplies (financialStatementsAndPriorYearReportToMinister : Bool)
    (withinFourMonthsOfYearEnd : Bool) : Bool :=
  financialStatementsAndPriorYearReportToMinister && withinFourMonthsOfYearEnd

def section46MinisterMustSeekInformation (considersRelevant : Bool) : Bool :=
  considersRelevant

def section46RelevantInformationMustBeIncluded (ministerDeemsInclusionAppropriate : Bool) : Bool :=
  ministerDeemsInclusionAppropriate

inductive PoliceSchoolTablingClock where
  | fromReceipt (days : Nat)
  | fromResumption (days : Nat)

def section46TablingTimely (clock : PoliceSchoolTablingClock) : Bool :=
  match clock with
  | .fromReceipt days | .fromResumption days => decide (days ≤ 30)

inductive PoliceMissionDuty where
  | maintainsPeaceOrderAndPublicSecurity
  | preventsAndRepressesCrimeAndOffencesWithinJurisdiction
  | pursuesOffenders
  | protectsPersonsPropertyRightsAndFreedoms
  | partnersWithConcernedCommunities
  | respectsVictimsAndAttendsToTheirNeeds
  | cooperatesWithCulturalPluralism
  | promotesAdequateCommunityRepresentationInForce
  | actsIndependentlyWithoutInterference

def section48MissionIncludes (_duty : PoliceMissionDuty) : Bool := true

def section49HasPeaceOfficerStatus (policeOfficer withinQuebec : Bool) : Bool :=
  policeOfficer && withinQuebec

def section49PeaceOfficerCapacityPreservesAgencyForThirdPersonCivilLiability
    (policeOfficerActsAsPeaceOfficer : Bool) : Bool :=
  policeOfficerActsAsPeaceOfficer

inductive MunicipalOfficerDeemedAgencyPurpose where
  | thirdPersonCivilLiability
  | industrialAccidentsAndOccupationalDiseasesAct

def section49MunicipalOfficerDeemedMinisterAgent (_purpose : MunicipalOfficerDeemedAgencyPurpose)
    (municipalOfficer actsAsPeaceOfficer ministerOrSureteRequested : Bool) : Bool :=
  municipalOfficer && actsAsPeaceOfficer && ministerOrSureteRequested

def section50SureteUnderPublicSecurityMinister : Bool := true

inductive SureteOffenceJurisdiction where
  | statutoryOffence (withinQuebec : Bool)
  | municipalByLawOffence (byLawApplies sureteServesMunicipality : Bool)

def section50SureteHasJurisdiction (offence : SureteOffenceJurisdiction) : Bool :=
  match offence with
  | .statutoryOffence withinQuebec => withinQuebec
  | .municipalByLawOffence applies serves => applies && serves

def section51SureteMayBeRequiredToReplaceMunicipalForce (divisionThreeConditionsMet : Bool) :
    Bool :=
  divisionThreeConditionsMet

def section51RegulatedServiceArrangementPermitted (regulatedCase tariffComplies : Bool) : Bool :=
  regulatedCase && tariffComplies

inductive SureteAgreementText where
  | french
  | english

def section51AgreedServiceArrangementPermitted (source : SureteAgreementText)
    (publicInterest specificSituationJustifies requesterPays
      agreementWithMinisterOrDesignee : Bool) : Bool :=
  requesterPays && agreementWithMinisterOrDesignee && match source with
  | .french => publicInterest && specificSituationJustifies
  | .english => publicInterest || specificSituationJustifies

def section52MustMaintainCentralInformationServiceAvailableToPoliceForces : Bool := true

def section52MinisterMayExtendInformationAccess
    (consultedDirectorGeneral peaceOfficerBodyFunctionsJustifyAccess
      conditionsDeterminedInWriting : Bool) : Bool :=
  consultedDirectorGeneral && peaceOfficerBodyFunctionsJustifyAccess &&
    conditionsDeterminedInWriting

def section53HeadquartersMustBeInMontreal
    (governmentRelocationOrderPublishedInGazette : Bool) : Bool :=
  !governmentRelocationOrderPublishedInGazette

def section54MinisterMustEstablishStationOrOffice (required : Bool) : Bool := required

inductive SureteOfficerRank where
  | directorGeneral
  | deputyDirector
  | chiefInspector
  | inspector
  | captain
  | lieutenant
  | sergeant
  | corporal
  | constable
  | auxiliaryConstable

inductive SureteRankClass where
  | seniorOfficer
  | juniorOfficer
  | constableOrAuxiliary
  deriving DecidableEq

def section55OfficerClass (rank : SureteOfficerRank) : SureteRankClass :=
  match rank with
  | .directorGeneral | .deputyDirector | .chiefInspector | .inspector | .captain | .lieutenant =>
      .seniorOfficer
  | .sergeant | .corporal => .juniorOfficer
  | .constable | .auxiliaryConstable => .constableOrAuxiliary

def section55DirectorGeneralCommandsWithDeputyAssistance : Bool := true

inductive SureteOtherPersonnel where
  | nonPolicePersonnel
  | cadet

def section55SureteIncludesOtherPersonnel (_personnel : SureteOtherPersonnel) : Bool := true

structure SureteDirectorAppointmentFacts where
  primeMinisterMotion : Bool
  candidateDeclaredFit : Bool
  primeMinisterDesignatedMemberAndAskedOtherAuthorizedParties : Bool
  candidateMetMembersAtSingleClosedMeetingBeforeProposal : Bool
  confidentialJointReportContainsEachRecommendation : Bool
  daysFromRequestToJointReport : Nat
  assemblyMembership : Nat
  approvingAssemblyMembers : Nat

def section56DirectorAppointmentComplies (facts : SureteDirectorAppointmentFacts) : Bool :=
  facts.primeMinisterMotion && facts.candidateDeclaredFit &&
    facts.primeMinisterDesignatedMemberAndAskedOtherAuthorizedParties &&
    facts.candidateMetMembersAtSingleClosedMeetingBeforeProposal &&
    facts.confidentialJointReportContainsEachRecommendation &&
    decide (facts.daysFromRequestToJointReport ≤ 15 ∧
      0 < facts.assemblyMembership ∧ facts.approvingAssemblyMembers ≤ facts.assemblyMembership ∧
      2 * facts.assemblyMembership ≤ 3 * facts.approvingAssemblyMembers)

def section56_1DirectorTermYears : Nat := 7

def section56_1DirectorTermRenewable : Bool := false

def section56_2CallTimingComplies
    (withinYearBeforeTermExpiry immediatelyUponVacancy : Bool) : Bool :=
  withinYearBeforeTermExpiry || immediatelyUponVacancy

structure SureteSelectionCommitteeSeats where
  publicSecurityDeputyMinisterOrQualifiedRepresentative : Bool
  recommendedFormerPoliceDirector : Bool
  municipalSectorRecommendation : Bool
  communityOrganizationWorkerChosenByMinister : Bool
  policeSchoolExecutiveDirectorOrQualifiedRepresentative : Bool

def section56_2CommitteeCompositionComplies (seats : SureteSelectionCommitteeSeats) : Bool :=
  seats.publicSecurityDeputyMinisterOrQualifiedRepresentative &&
    seats.recommendedFormerPoliceDirector && seats.municipalSectorRecommendation &&
    seats.communityOrganizationWorkerChosenByMinister &&
    seats.policeSchoolExecutiveDirectorOrQualifiedRepresentative

def section56_2EvaluationAndReportComply
    (promptEvaluationUsingRegulatoryCriteria immediateReportListingFitInterviewedCandidates
      recordsAndProceedingsConfidential : Bool) : Bool :=
  promptEvaluationUsingRegulatoryCriteria && immediateReportListingFitInterviewedCandidates &&
    recordsAndProceedingsConfidential

def section56_2MinisterMustPublishNewCall (evaluationConcluded : Bool) (fitCandidates : Nat) : Bool :=
  evaluationConcluded && decide (fitCandidates < 2)

def section56_2CommitteeRemunerationAllowed (governmentExceptionApplies : Bool) : Bool :=
  governmentExceptionApplies

def section56_2CommitteeExpensesReimbursable (incurredInDuties governmentConditionsMet : Bool) :
    Bool :=
  incurredInDuties && governmentConditionsMet

def section56_3DirectorHoldsOver (termExpired replacementInOffice : Bool) : Bool :=
  termExpired && !replacementInOffice

def section56_3ResignationNoticeComplies (directorGaveWrittenNoticeToMinister : Bool) : Bool :=
  directorGaveWrittenNoticeToMinister

def section56_3MinisterResignationNotificationComplies
    (informedAssemblyPresidentPromptlyInWriting : Bool) : Bool :=
  informedAssemblyPresidentPromptlyInWriting

def section56_4PaidProvisionalReliefPermitted (urgentSituationRequiresPromptAction
    presumedSeriousFault : Bool) : Bool :=
  urgentSituationRequiresPromptAction || presumedSeriousFault

structure SureteDirectorDismissalFacts where
  causeExists : Bool
  primeMinisterMotion : Bool
  priorWrittenEthicsCommissionerReportReceivedByMinister : Bool
  requiredMemberDesignationAndRequestsMade : Bool
  summaryAvailableAtSingleClosedMeeting : Bool
  assemblyMembership : Nat
  approvingAssemblyMembers : Nat

def section56_5AssemblyDismissalRequirementsMet (facts : SureteDirectorDismissalFacts) : Bool :=
  facts.causeExists && facts.primeMinisterMotion &&
    facts.priorWrittenEthicsCommissionerReportReceivedByMinister &&
    facts.requiredMemberDesignationAndRequestsMade && facts.summaryAvailableAtSingleClosedMeeting &&
    decide (0 < facts.assemblyMembership ∧ facts.approvingAssemblyMembers ≤ facts.assemblyMembership ∧
      2 * facts.assemblyMembership ≤ 3 * facts.approvingAssemblyMembers)

def section56_5_1UnpaidSuspensionRequirementsMet
    (causeExists ministerRecommended priorWrittenEthicsCommissionerReportReceivedByMinister : Bool)
    (durationAtMostThreeMonths : Bool) : Bool :=
  causeExists && ministerRecommended && priorWrittenEthicsCommissionerReportReceivedByMinister &&
    durationAtMostThreeMonths

def section56_5_2EthicsCommissionerReportComplies
    (inquiryConducted writtenReportToMinister addressesCauseAndSufficiency : Bool) : Bool :=
  inquiryConducted && writtenReportToMinister && addressesCauseAndSufficiency

def section56_5_2PublicInquiryPowerOrImmunityApplies
    (ethicsCommissionerOrInquiryDesignee powerOrImmunityUnderPublicInquiryAct
      powerIsImprisonmentOrder : Bool) : Bool :=
  ethicsCommissionerOrInquiryDesignee && powerOrImmunityUnderPublicInquiryAct &&
    !powerIsImprisonmentOrder

def section56_6DeputyAppointmentComplies (governmentAppointed directorGeneralRecommended : Bool) :
    Bool :=
  governmentAppointed && directorGeneralRecommended

def section56_7DirectorAndDeputyEligible (section115ParagraphOneConditionsOtherThanItem4Met : Bool) :
    Bool :=
  section115ParagraphOneConditionsOtherThanItem4Met

def section56_7DirectorRemunerationReductionPermitted (remunerationAlreadySet : Bool) : Bool :=
  !remunerationAlreadySet

def section56_7GovernmentSetsWorkConditionsCompensationAndBenefits : Bool := true

def section56_8DeputyMayActDuringAbsenceOrInability
    (ministerDesignatedDeputy directorAbsentOrUnable durationWithinAbsenceOrInability : Bool) :
    Bool :=
  ministerDesignatedDeputy && directorAbsentOrUnable && durationWithinAbsenceOrInability

def section56_8DeputyMayActDuringVacancy
    (ministerDesignatedDeputy positionVacant periodAtMostEighteenMonths : Bool) : Bool :=
  ministerDesignatedDeputy && positionVacant && periodAtMostEighteenMonths

def section56_9DirectorGeneralAppoints (rank : SureteOfficerRank) : Bool :=
  match rank with
  | .directorGeneral | .deputyDirector => false
  | _ => true

end QuebecLaw.Police
