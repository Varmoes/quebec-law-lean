namespace QuebecLaw.ConstructionLabour

inductive CommissionInterference where
  | molests
  | hinders
  | insults
  | otherwiseObstructsPerformance

def section84InterferenceFine (_conduct : CommissionInterference)
    (targetsCommissionMemberOrEmployeeInPerformanceOfDuties : Bool) : Option (Nat × Nat) :=
  if targetsCommissionMemberOrEmployeeInPerformanceOfDuties then some (2500, 25000) else none

def section85InBargainingUnit (commissionEmployee authorizedForListedPowers : Bool) : Bool :=
  commissionEmployee && authorizedForListedPowers

def section85AssociationRestrictionSatisfied
    (affiliatedWithProscribedAssociationOrOrganization
      hasServiceAgreementWithProscribedAssociationOrOrganization : Bool) : Bool :=
  !affiliatedWithProscribedAssociationOrOrganization &&
    !hasServiceAgreementWithProscribedAssociationOrOrganization

def section85_0_1EligibleForAuthorization
    (goodMoralCharacter qualifyingEmploymentRelatedConvictionAnywhere : Bool) : Bool :=
  goodMoralCharacter && !qualifyingEmploymentRelatedConvictionAnywhere

inductive ConstructionTrainingObjective where
  | qualifiedVersatileWorkforceReflectingSectorNeeds
  | promotesEmployment
  | adjustment
  | retention
  | reemployment
  | mobility

def section85_1ObjectiveExpressed (frenchText : Bool)
    (objective : ConstructionTrainingObjective) : Bool :=
  match objective with
  | .promotesEmployment => frenchText
  | _ => true

def section85_2MinisterMustDevelopAndProposeWorkforcePoliciesAndMeasures : Bool := true

def section85_3VocationalTrainingProgramProcessMet
    (consultedTrainingCommittee developedProgram submittedForMinisterApproval : Bool) : Bool :=
  consultedTrainingCommittee && developedProgram && submittedForMinisterApproval

def section85_4EducationalInstitutionTrainingAdviceProcessMet
    (consultedTrainingCommittee advisedEducationMinister : Bool) : Bool :=
  consultedTrainingCommittee && advisedEducationMinister

def section85_4_1AnnualStatementComplies (issueMonth : Nat)
    (statesPrecedingYearContributions attestsWhetherPrecedingYearTrainingOutlaysMade : Bool) :
    Bool :=
  decide (1 ≤ issueMonth ∧ issueMonth ≤ 2) && statesPrecedingYearContributions &&
    attestsWhetherPrecedingYearTrainingOutlaysMade

inductive ConstructionCompetencyCredential where
  | journeyman (commissionIssued applicableToTrade : Bool)
  | occupation (commissionIssued : Bool)
  | apprentice (commissionIssued holdsCommissionApprenticeshipBooklet applicableToTrade : Bool)
  | exemption (holdsExemption applicableToTrade : Bool)

def section85_5GeneralCredentialRequirementMet (credential : ConstructionCompetencyCredential)
    (certificateOrExemptionProofInPossession : Bool) : Bool :=
  certificateOrExemptionProofInPossession && match credential with
  | .journeyman issued _ | .occupation issued | .exemption issued _ => issued
  | .apprentice issued booklet _ => issued && booklet

def section85_6TradeCredentialRequirementMet (credential : ConstructionCompetencyCredential)
    (certificateOrExemptionProofInPossession : Bool) : Bool :=
  certificateOrExemptionProofInPossession && match credential with
  | .journeyman issued applicable | .exemption issued applicable => issued && applicable
  | .apprentice issued booklet applicable => issued && booklet && applicable
  | .occupation _ => false

def section85_6AdditionalOccupationCredentialRequirementMet
    (requiredByApplicableCommissionRegulation commissionOccupationCertificateHeldAndPossessed :
      Bool) : Bool :=
  !requiredByApplicableCommissionRegulation || commissionOccupationCertificateHeldAndPossessed

structure CompetencyDocumentContents where
  identifiesNameAddressDomicileRegionBirthDateAndIdentificationNumber : Bool
  isCompetencyCertificate : Bool
  identifiesTradeOrOccupation : Bool
  includesValidityAndExpiryDates : Bool
  includesOtherInformationRequiredByLaw : Bool
  governmentFixedPhotoRequirementInForce : Bool
  includesEmployeePhoto : Bool

def section85_7DocumentContentsComply (contents : CompetencyDocumentContents) : Bool :=
  contents.identifiesNameAddressDomicileRegionBirthDateAndIdentificationNumber &&
    (!contents.isCompetencyCertificate || contents.identifiesTradeOrOccupation) &&
    contents.includesValidityAndExpiryDates && contents.includesOtherInformationRequiredByLaw &&
    (!contents.governmentFixedPhotoRequirementInForce || contents.includesEmployeePhoto)

/-- A job site aggregates work by one employer on one project. The count is per union. -/
def section86StewardsAllowed (membersEmployedAtJobSite : Nat) : Nat :=
  if 7 ≤ membersEmployedAtJobSite then 1 + (membersEmployedAtJobSite - 7) / 50 else 0

def section86ElectionComplies (secretBallot candidateIsMemberAlreadyEmployed : Bool)
    (membersAlreadyEmployed votesForCandidate : Nat) : Bool :=
  secretBallot && candidateIsMemberAlreadyEmployed &&
    decide (membersAlreadyEmployed < 2 * votesForCandidate ∧ votesForCandidate ≤ membersAlreadyEmployed)

def section86DeclarationDeadlinesMet (daysFromElectionToUnion daysFromReceiptToCommission : Nat) :
    Bool :=
  decide (daysFromElectionToUnion ≤ 10 ∧ daysFromReceiptToCommission ≤ 10)

def section86DeclarationComplies
    (statesNoSection26Contravention usesCommissionForm followsRequiredTransmissionMethod : Bool)
    (daysFromElectionToUnion daysFromReceiptToCommission : Nat) : Bool :=
  statesNoSection26Contravention && usesCommissionForm && followsRequiredTransmissionMethod &&
    section86DeclarationDeadlinesMet daysFromElectionToUnion daysFromReceiptToCommission

def section86EmployerMustRecognize (dulyElected writtenElectionNoticeToEmployer
    requiredDeclarationForwardedToCommission : Bool) : Bool :=
  dulyElected && writtenElectionNoticeToEmployer && requiredDeclarationForwardedToCommission

def section86MayInvestigateAndDiscussCollectiveAgreementDispute
    (duringWorkingHours employerRepresentativeNotified : Bool) : Bool :=
  duringWorkingHours && employerRepresentativeNotified

def section86StewardMustPerformReasonableWorkAndStickToStatutoryDuties : Bool := true

def section86AgreedDailyUnionActivityTimeValid (agreedMinutes : Nat)
    (numberOfRepresentedEmployeesConsidered : Bool) : Bool :=
  decide (agreedMinutes ≤ 180) && numberOfRepresentedEmployeesConsidered

def section86MustAccountForProlongedAbsence (exceedsAgreedTime : Bool) : Bool := exceedsAgreedTime

def section86ProlongedUnionActivityWagesBarred
    (beyondAgreedTime prolongationAccountedFor : Bool) : Bool :=
  beyondAgreedTime && !prolongationAccountedFor

def section86EmploymentPriority (membersStillEmployedAtJobSite : Nat)
    (workInStewardsTradeSpecialtyOrOccupation : Bool) : Bool :=
  decide (7 ≤ membersStillEmployedAtJobSite) && workInStewardsTradeSpecialtyOrOccupation

def section86UnpaidTrainingLeaveRequirementsMet (stewardAndUnionDecidedTrainingNeeded
    appropriateClasses durationNegotiated employerAuthorizedInAdvance : Bool) : Bool :=
  stewardAndUnionDecidedTrainingNeeded && appropriateClasses && durationNegotiated &&
    employerAuthorizedInAdvance

def section86EmployerMayRefuseTrainingAuthorization (reasonableCause : Bool) : Bool :=
  reasonableCause

def section86LayoffAdvanceNoticeRequired (layoffDays : Nat) : Bool := decide (5 < layoffDays)

/-- The union notice counts only if given in writing. Return the hours owed at the prevailing wage rate without premium. -/
def section86LayoffIndemnityHours (layoffDays stewardNoticeWorkingDays
    writtenUnionNoticeWorkingDays : Nat) : Nat :=
  if section86LayoffAdvanceNoticeRequired layoffDays then
    4 * (3 - min stewardNoticeWorkingDays writtenUnionNoticeWorkingDays)
  else 0

def section86_1AssociationFilingComplies (requiredInformationCurrent trueCopyProvided
    filedAsSpecified officerCertifiedAccuracy : Bool) : Bool :=
  requiredInformationCurrent && trueCopyProvided && filedAsSpecified && officerCertifiedAccuracy

def section86_1UpdateTimely (daysAfterModification : Nat) : Bool :=
  decide (daysAfterModification ≤ 30)

def section87StewardClauseDeemedUnwritten
    (relatesToJobSiteStewardFunctions concernsOccupationalHealthAndSafetyDelegate : Bool) : Bool :=
  relatesToJobSiteStewardFunctions && !concernsOccupationalHealthAndSafetyDelegate

inductive StewardCollectiveAgreementRecourse where
  | recognition
  | employmentPriority
  | trainingLeave
  | layoffNotice

def section87AgreementRecoursesApply (_subject : StewardCollectiveAgreementRecourse)
    (disputeOverApplication : Bool) : Bool :=
  disputeOverApplication

def section88EmployeeRefusalProhibited
    (employerOrderedInstallationOrHandling workWithinRelatedTradesOrJobs
      protectedBySafetyActOrHazardousWorkClause : Bool) : Bool :=
  employerOrderedInstallationOrHandling && workWithinRelatedTradesOrJobs &&
    !protectedBySafetyActOrHazardousWorkClause

def section88AssociationPressureProhibited
    (associationOrAgentObligesOrAttemptsToForceRefusal employerRequestedInstallationOrHandling
      protectedBySafetyActOrHazardousWorkClause : Bool) : Bool :=
  associationOrAgentObligesOrAttemptsToForceRefusal && employerRequestedInstallationOrHandling &&
    !protectedBySafetyActOrHazardousWorkClause

def section89CollectiveAgreementClauseDeemedUnwritten
    (concernsSection88ParagraphAOrB concernsOccupationalHealthAndSafety : Bool) : Bool :=
  concernsSection88ParagraphAOrB && !concernsOccupationalHealthAndSafety

def section90AgreementAbsolutelyNull (concernsUnionLabelMaterials : Bool) : Bool :=
  concernsUnionLabelMaterials

inductive DisqualificationReviewApplicant where
  | employee
  | association
  | commission
  | attorneyGeneral

def section91JudicialReviewAvailable (_applicant : DisqualificationReviewApplicant)
    (allegesSection26Disqualification : Bool) : Bool :=
  allegesSection26Disqualification

def section91PunitiveDamagesUsesSection117 : Bool := true

def section91OfficeVacant (judgmentOnApplicationDisqualifiesOccupant _appealed : Bool) : Bool :=
  judgmentOnApplicationDisqualifiesOccupant

def section92CommissionContinuesManagingPlan
    (complementarySocialBenefitsPlan _collectiveAgreementExpired : Bool) : Bool :=
  complementarySocialBenefitsPlan

inductive ComplementaryPlanExpense where
  | administration
  | benefitsDue
  | insurancePremium
  | expenseOfSameKind

def section92MayRetainPlanReceipts (_expense : ComplementaryPlanExpense)
    (amountNecessary : Bool) : Bool :=
  amountNecessary

def section92MustEntrustAnnualSurplusToCaisse (annualSurplus : Bool) : Bool := annualSurplus

def section92MayMandatePlanAdministration
    (compliesWithSection11 compliesWithSection92Paragraph2 : Bool) : Bool :=
  compliesWithSection11 && compliesWithSection92Paragraph2

def section92_1MayRetainSection4PurposeReceipts
    (collectedForSection4Paragraph9 necessaryForAdministrationOrRelatedExpenses : Bool) : Bool :=
  collectedForSection4Paragraph9 && necessaryForAdministrationOrRelatedExpenses

end QuebecLaw.ConstructionLabour
