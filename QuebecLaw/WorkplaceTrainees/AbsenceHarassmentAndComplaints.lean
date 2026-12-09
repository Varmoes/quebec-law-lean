namespace QuebecLaw.WorkplaceTrainees

/-- P-39.3, s. 16. The s. 14 case uses its own advance notice requirement. -/
def traineeAbsenceNoticeCompliant
    (absenceUnder14 notifiedAsSoonAsPossible : Bool) (advanceNoticeDays : Nat) : Bool :=
  if absenceUnder14 then 7 ≤ advanceNoticeDays else notifiedAsSoonAsPossible

/-- P-39.3, s. 17. -/
def traineeMayBeAbsentForPregnancyExamination
    (pregnancyRelated medicalExamination examinationByAuthorizedHealthProfessional : Bool) :
    Bool :=
  pregnancyRelated && (medicalExamination || examinationByAuthorizedHealthProfessional)

def pregnancyExaminationAbsenceNoticeCompliant
    (employerNotifiedOfTimeOfAbsenceAsSoonAsPossible : Bool) : Bool :=
  employerNotifiedOfTimeOfAbsenceAsSoonAsPossible

/-- P-39.3, s. 18. Sexual conduct falls under the same statutory tests. The
single serious incident route retains the requirement of injury to dignity or integrity. -/
def traineePsychologicalHarassment
    (vexatiousRepeatedAndHostileOrUnwanted singleSeriousIncident
      harmsDignityOrPsychologicalOrPhysicalIntegrity harmfulEnvironment
      lastingHarmfulEffect : Bool) : Bool :=
  harmsDignityOrPsychologicalOrPhysicalIntegrity &&
    ((vexatiousRepeatedAndHostileOrUnwanted && harmfulEnvironment) ||
      (singleSeriousIncident && lastingHarmfulEffect))

/-- P-39.3, s. 19. -/
def traineeEntitledToHarassmentFreeEnvironment : Bool := true

/-- Apply to the employer and the institution or order, as applicable. -/
def traineeHarassmentPreventionAndResponseDutiesMet
    (reasonablePreventionMeasuresTaken awareOfHarassment
      reasonableProtectionAndCessationMeasuresTaken : Bool) : Bool :=
  reasonablePreventionMeasuresTaken &&
    (!awareOfHarassment || reasonableProtectionAndCessationMeasuresTaken)

def traineeHarassmentPolicyDutyMet
    (employerReceivesTrainee policyUnderLabourStandardsSection81_19MadeAvailable : Bool) : Bool :=
  !employerReceivesTrainee || policyUnderLabourStandardsSection81_19MadeAvailable

inductive TraineeProhibitedPracticeActor where
  | employer | applicableEducationalInstitution | applicableProfessionalOrder | agentOfCoveredActor
  | other
  deriving DecidableEq, Repr

inductive TraineeSanction where
  | endsTraining | dismissal | suspension | transfer | discrimination | reprisal | otherSanction
  deriving DecidableEq, Repr

inductive TraineeProtectedGround where
  | exercisedStatutoryRight | ongoingCommissionInquiry | informationToCommissionOrTestimony
  | evasionOfAct | adaptedLabourStandardsSection122FirstParagraph (subparagraph : String)
  | other
  deriving DecidableEq, Repr

/-- P-39.3, s. 20. The distinct cross-reference to s. 122, second paragraph,
also applies with necessary adaptations. -/
def traineeSanctionProhibited
    (actor : TraineeProhibitedPracticeActor) (_sanction : TraineeSanction)
    (ground : TraineeProtectedGround) : Bool :=
  actor != .other &&
    match ground with
    | .exercisedStatutoryRight | .ongoingCommissionInquiry | .informationToCommissionOrTestimony |
        .evasionOfAct => true
    | .adaptedLabourStandardsSection122FirstParagraph subparagraph =>
      ["2.1", "4", "6", "7", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19",
        "20"].contains subparagraph
    | .other => false

inductive TraineeComplaintFiler where
  | trainee | studentRightsNonprofit | studentAssociation | studentAssociationAlliance
  | other
  deriving DecidableEq, Repr

/-- P-39.3, ss. 21 and 26. Third-party filing requires written consent from
the trainee or, for a multi-trainee harassment complaint, all represented trainees. -/
def traineeComplaintFilerAuthorized (allRepresentedTraineesConsentedInWriting : Bool) :
    TraineeComplaintFiler → Bool
  | .trainee => true
  | .studentRightsNonprofit | .studentAssociation | .studentAssociationAlliance =>
    allRepresentedTraineesConsentedInWriting
  | .other => false

/-- P-39.3, s. 21. The clock starts at occurrence of the practice complained of. -/
def traineeProhibitedPracticeCommissionComplaintRequirementsMet
    (believesVictimOfSection20Practice submittedInWritingToCommission : Bool)
    (filer : TraineeComplaintFiler) (writtenConsentIfRepresented : Bool)
    (daysSincePractice : Nat) : Bool :=
  believesVictimOfSection20Practice && submittedInWritingToCommission &&
    traineeComplaintFilerAuthorized writtenConsentIfRepresented filer && (daysSincePractice ≤ 45)

def timelyTribunalFilingPreventsCommissionFilingObjection
    (complaintFiledWithAdministrativeLabourTribunal : Bool) (daysSincePractice : Nat) : Bool :=
  complaintFiledWithAdministrativeLabourTribunal && (daysSincePractice ≤ 45)

/-- P-39.3, s. 22. Appointment requires consent and a mediator new to the matter in that capacity. -/
def commissionMayAppointTraineeComplaintMediator
    (traineeAndEmployerAgree applicableInstitutionOrOrderAgrees
      proposedMediatorHasNotActedInMatterInAnotherCapacity : Bool) : Bool :=
  traineeAndEmployerAgree && applicableInstitutionOrOrderAgrees &&
    proposedMediatorHasNotActedInMatterInAnotherCapacity

def traineeComplaintMediatorMayEndMediation (considersInterventionNotUsefulOrAppropriate : Bool) :
    Bool :=
  considersInterventionNotUsefulOrAppropriate

def traineeComplaintMediationEndNoticeCompliant
    (mediatorEndedMediation partiesNotifiedInWriting : Bool) : Bool :=
  !mediatorEndedMediation || partiesNotifiedInWriting

def traineeMediationInformationConfidential (verbalOrWrittenInformationGatheredInRole : Bool) :
    Bool :=
  verbalOrWrittenInformationGatheredInRole

def traineeMediatorProtectedFromCompelledDisclosure
    (informationLearnedOrDocumentMadeOrObtainedInRole beforeJudicialOrQuasiJudicialAuthority
      penalMatter courtDeterminesProofNecessaryForFullAndCompleteDefence : Bool) : Bool :=
  informationLearnedOrDocumentMadeOrObtainedInRole && beforeJudicialOrQuasiJudicialAuthority &&
    !(penalMatter && courtDeterminesProofNecessaryForFullAndCompleteDefence)

def traineeMediationDocumentPublicAccessBarApplies (documentMadeOrObtainedInMediatorRole : Bool) :
    Bool :=
  documentMadeOrObtainedInMediatorRole

/-- P-39.3, ss. 23–24. -/
def prohibitedPracticeComplaintMustBeReferredWithoutDelay
    (commissionReceivedComplaint noSettlement : Bool) : Bool :=
  commissionReceivedComplaint && noSettlement

def commissionMayRepresentTraineeInProhibitedPracticeProceeding
    (proceedingRelatesToProhibitedPracticeDivision traineeInCertifiedEmployeeGroup : Bool) : Bool :=
  proceedingRelatesToProhibitedPracticeDivision && !traineeInCertifiedEmployeeGroup

/-- P-39.3, s. 25. The simple presumption shifts proof of another good and
sufficient cause to the applicable employer, institution or order. -/
def traineeRetaliationPresumptionApplies
    (exerciseOfStatutoryRightShownToTribunalSatisfaction challengedSanctionOrAction : Bool) :
    Bool :=
  exerciseOfStatutoryRightShownToTribunalSatisfaction && challengedSanctionOrAction

def traineeRetaliationPresumptionRebutted
    (presumptionApplies applicableRespondentProvedOtherGoodAndSufficientCause : Bool) : Bool :=
  presumptionApplies && applicableRespondentProvedOtherGoodAndSufficientCause

/-- P-39.3, s. 26. The two-year clock is measured from the last manifestation. -/
def traineeHarassmentCommissionComplaintRequirementsMet
    (believesVictimOfPsychologicalHarassment submittedInWritingToCommission
      employeeCoveredByCollectiveAgreement agreementProvidesHarassmentRecourseForEmployee : Bool)
    (filer : TraineeComplaintFiler) (writtenConsentIfRepresented
      withinTwoYearsOfLastManifestation : Bool) : Bool :=
  believesVictimOfPsychologicalHarassment && submittedInWritingToCommission &&
    !(employeeCoveredByCollectiveAgreement && agreementProvidesHarassmentRecourseForEmployee) &&
    traineeComplaintFilerAuthorized writtenConsentIfRepresented filer &&
    withinTwoYearsOfLastManifestation

/-- P-39.3, s. 27. The duty on receipt and power to inquire on own initiative are distinct. -/
def commissionMustInvestigateTraineeHarassmentWithDueDispatch
    (commissionReceivedComplaint : Bool) : Bool :=
  commissionReceivedComplaint

def commissionMayInvestigateTraineeHarassmentOnOwnInitiative : Bool := true

def adaptedInquiryRulesApplyToTraineeHarassmentInquiry (conductedUnder27 : Bool) : Bool :=
  conductedUnder27

/-- P-39.3, s. 28. -/
def traineeHarassmentComplaintMustBeReferredWithoutDelay
    (inquiryCompleted noSettlement commissionAgreesToProceed : Bool) : Bool :=
  inquiryCompleted && noSettlement && commissionAgreesToProceed

end QuebecLaw.WorkplaceTrainees
