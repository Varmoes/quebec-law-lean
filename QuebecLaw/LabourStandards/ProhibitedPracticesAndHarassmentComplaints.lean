namespace QuebecLaw.LabourStandards

inductive ProhibitedPracticeMeasure where
  | dismissal | suspension | transfer | discrimination | reprisals | otherSanction

inductive Section122Ground where
  | labourStandardsRightOtherThanSection84_1
  | commissionInquiryAtEmployersEstablishment
  | informationToCommissionOrRelatedTestimony
  | reportOfHarassmentOfAnotherOrCooperation
  | actualOrPotentialGarnishment
  | coveredSupportDebtor
  | pregnancy
  | evasionOfLabourStandardsActOrRegulation
  | refusalOfExtraHoursForQualifyingCare (reasonableAlternativeStepsTaken : Bool)
  | coveredWrongdoingOrFinancialNoncomplianceReportingOrCooperation
  | voluntaryRetirementSavingsRight
  | evasionOfVoluntaryRetirementSavingsAct
  | montrealInspectorGeneralCommunicationOrCooperation
  | maltreatmentReportOrCooperation
  | professionalOrderSyndicInformation
  | qualifyingPublicProcurementDisclosureOrCooperation
  | qualifyingMunicipalEthicsDisclosureOrCooperation
  | qualifyingConstructionSectorDisclosureOrCooperation
  | qualifyingBuildingSectorDisclosureOrCooperation
  | summonedAsJurorOrServedAsJuror
  | calledToCourtOrServedAsWitness
  | qualifyingStudentOmbudsmanReportComplaintCooperationOrAccompaniment
  | qualifyingChildcareComplaintInformationOrCooperation
  | other

/-- Section 122, first paragraph. Grounds with external statutory conditions
    include those conditions in their supplied classification. -/
def employerMeasureProhibitedUnderSection122
    (_measure : ProhibitedPracticeMeasure) (ground : Section122Ground)
    (actorIsEmployerOrAgent actionBasedOnGround : Bool) : Bool :=
  actorIsEmployerOrAgent && actionBasedOnGround && match ground with
    | .refusalOfExtraHoursForQualifyingCare stepsTaken => stepsTaken
    | .other => false
    | _ => true

/-- Section 122, second paragraph. The employer acts on their own initiative. -/
def employerMustTransferPregnantEmployee
    (employeePregnant conditionsPhysicallyDangerousToEmployeeOrUnbornChild : Bool) : Bool :=
  employeePregnant && conditionsPhysicallyDangerousToEmployeeOrUnbornChild

def pregnantEmployeeMayRefuseTransfer
    (presentedMedicalCertificateAttestingConditionsNotDangerousAsAlleged : Bool) : Bool :=
  presentedMedicalCertificateAttestingConditionsNotDangerousAsAlleged

inductive RetirementAgeMeasure where
  | dismissal
  | suspension
  | retirement
  | discrimination
  | reprisals

/-- Section 122.1. The retirement threshold may arise from law, plan, agreement,
    substitute award, decree or the employer's usual practice. -/
def retirementThresholdMeasureProhibited
    (_measure : RetirementAgeMeasure)
    (employerOrAgent basedOnMeetingApplicableAgeOrServiceThreshold : Bool) : Bool :=
  employerOrAgent && basedOnMeetingApplicableAgeOrServiceThreshold

inductive ProhibitedPracticeComplaintGround where
  | section122
  | retirementDismissalSuspensionOrRetirementUnderSection122_1

inductive ProhibitedPracticeComplaintRecipient where
  | commission
  | tribunal
  | other

/-- Sections 123 and 123.1. Timely filing with the Tribunal protects against
    the objection that the complaint was not filed with the Commission. -/
def prohibitedPracticeComplaintTimelyFiled
    (ground : ProhibitedPracticeComplaintGround) (recipient : ProhibitedPracticeComplaintRecipient)
    (daysFromPractice : Nat) : Bool :=
  let limit := match ground with
    | .section122 => 45
    | .retirementDismissalSuspensionOrRetirementUnderSection122_1 => 90
  decide (daysFromPractice ≤ limit) && match recipient with
    | .commission | .tribunal => true
    | .other => false

inductive PresumptionContinuationLeave where
  | section81_2
  | section81_4
  | section81_10
  | other

/-- Section 123.2. This is a guaranteed minimum after return, not an outer cutoff. -/
def prohibitedPracticePresumptionWithinGuaranteedPostLeavePeriod
    (leave : PresumptionContinuationLeave) (presumptionOtherwiseApplies employeeReturned : Bool)
    (weeksAfterReturn : Nat) : Bool :=
  presumptionOtherwiseApplies && employeeReturned && decide (weeksAfterReturn ≤ 20) &&
    match leave with
    | .other => false
    | _ => true

/-- Section 123.3. -/
def commissionMayAppointComplaintMediator
    (partiesAgree mediatorDidNotPreviouslyActInAnotherCapacity : Bool) : Bool :=
  partiesAgree && mediatorDidNotPreviouslyActInAnotherCapacity

def complaintMediatorMayTerminateMediation
    (interventionConsideredNotUsefulOrAppropriate : Bool) : Bool :=
  interventionConsideredNotUsefulOrAppropriate

def complaintMediatorMustNotifyPartiesInWritingOfTermination (mediationTerminatedByMediator : Bool) :
    Bool :=
  mediationTerminatedByMediator

def complaintMediationInformationMustRemainConfidential : Bool := true

def mediatorMayBeCompelledToDiscloseForPenalDefence
    (penalMatter courtConsidersProofNecessaryForFullAndCompleteDefence : Bool) : Bool :=
  penalMatter && courtConsidersProofNecessaryForFullAndCompleteDefence

def rightToAccessMediationDocumentUnderAccessActSection9 : Bool := false

/-- Section 123.4. Labour Code and Tribunal Act rules for exercise of an employee
    right apply with necessary modifications. -/
def commissionMustReferUnsettledProhibitedPracticeComplaintWithoutDelay
    (commissionReceivedComplaint noSettlementReached : Bool) : Bool :=
  commissionReceivedComplaint && noSettlementReached

def reinstatementBarUnderSection123_4
    (domesticOrExclusivelyProvidesCoveredCare employedInEmployersDwelling : Bool) : Bool :=
  domesticOrExclusivelyProvidesCoveredCare && employedInEmployersDwelling

/-- Section 123.5. This restriction concerns representation under the prohibited-practice division. -/
def commissionMayRepresentEmployeeInProhibitedPracticeProceeding
    (proceedingUnderDivision employeeOutsideCertifiedGroup : Bool) : Bool :=
  proceedingUnderDivision && employeeOutsideCertifiedGroup

inductive PsychologicalHarassmentComplaintFiler where
  | employeeBelievesVictimized
  | nonprofitDefendingEmployeeRights (allRepresentedEmployeesConsentInWriting : Bool)
  | other

/-- Section 123.6. -/
def psychologicalHarassmentComplaintMayBeFiled
    (writtenComplaint : Bool) (filer : PsychologicalHarassmentComplaintFiler) : Bool :=
  writtenComplaint && match filer with
    | .employeeBelievesVictimized => true
    | .nonprofitDefendingEmployeeRights consent => consent
    | .other => false

def discriminatoryHarassmentComplaintMustBeSentToHumanRightsCommission
    (complaintProperlyFiled concernsDiscriminatoryBehaviour employeeConsents
      ministerApprovedInterCommissionAgreementApplies : Bool) : Bool :=
  complaintProperlyFiled && concernsDiscriminatoryBehaviour && employeeConsents &&
    ministerApprovedInterCommissionAgreementApplies

/-- Section 123.7. -/
def psychologicalHarassmentComplaintWithinLimitation
    (withinTwoYearsOfLastIncidence : Bool) : Bool :=
  withinTwoYearsOfLastIncidence

/-- Section 123.8. Inquiry incorporates sections 103–110 and 123.3 as adapted. -/
def commissionMustPromptlyInquireIntoPsychologicalHarassmentComplaint
    (complaintReceived : Bool) : Bool :=
  complaintReceived

/-- Section 123.9. The deadline runs from a decision under section 107 or 107.1. -/
def employeeOrOrganizationMayRequestHarassmentComplaintReferral
    (commissionRefusedToActOnComplaint applicantIsEmployeeOrOrganizationWithWrittenConsent
      writtenRequestToCommission : Bool) (daysFromQualifiedDecision : Nat) : Bool :=
  commissionRefusedToActOnComplaint && applicantIsEmployeeOrOrganizationWithWrittenConsent &&
    writtenRequestToCommission && decide (daysFromQualifiedDecision ≤ 30)

/-- Section 123.10. Sections 123.3(3) and (4) also govern this mediation. -/
def commissionMayAskMinisterToAppointHarassmentMediator
    (inquiryOngoing partiesAgree : Bool) : Bool :=
  inquiryOngoing && partiesAgree

def commissionMayAssistEmployeeInHarassmentMediation (employeeRequested : Bool) : Bool :=
  employeeRequested

/-- Section 123.11. -/
def employeeDeemedAtWorkDuringHarassmentMediation
    (mediationSession employmentContractStillInEffect : Bool) : Bool :=
  mediationSession && employmentContractStillInEffect

/-- Section 123.12. -/
def commissionMustReferHarassmentComplaintWithoutDelay
    (inquiryEnded noSettlement commissionAgreesToPursue : Bool) : Bool :=
  inquiryEnded && noSettlement && commissionAgreesToPursue

/-- Section 123.13. -/
def commissionMayRepresentEmployeeInTribunalHarassmentProceeding
    (tribunalProceedingUnderHarassmentDivision : Bool) : Bool :=
  tribunalProceedingUnderHarassmentDivision

inductive HarassmentTribunalRulesSource where
  | tribunalActRulesOnTribunalMembersDecisionsOrJurisdiction
  | labourCodeSection100_12
  | other

/-- Section 123.14. The incorporated rules apply with necessary modifications. -/
def HarassmentTribunalRulesSource.appliesWithAdaptation : HarassmentTribunalRulesSource → Bool
  | .other => false
  | _ => true

end QuebecLaw.LabourStandards
