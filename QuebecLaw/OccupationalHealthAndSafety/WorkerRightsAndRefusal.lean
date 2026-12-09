namespace QuebecLaw.OccupationalHealthAndSafety

def section9_workingConditionsRight
    (respectsHealth respectsSafety respectsPhysicalAndMentalIntegrityOrWellBeing : Prop) : Prop :=
  respectsHealth ∧ respectsSafety ∧ respectsPhysicalAndMentalIntegrityOrWellBeing

def section10_trainingInformationAndCounselling
    (occupationalTrainingInformationAndCounsellingServices availableAppropriateInstructionTrainingAndSupervision :
      Prop) : Prop :=
  occupationalTrainingInformationAndCounsellingServices ∧ availableAppropriateInstructionTrainingAndSupervision

def section10_healthServicesRight
    (preventiveAndCurativeServicesCorrespondToExposureRisks : Prop) : Prop :=
  preventiveAndCurativeServicesCorrespondToExposureRisks

def section10_requiredMedicalExamBenefits
    (inEmploymentAndRequiredUnderActAndRegulations wagesForExamAndNecessaryTravel
      employerBearsExamTravelAndAccommodationCosts : Prop) : Prop :=
  inEmploymentAndRequiredUnderActAndRegulations →
    wagesForExamAndNecessaryTravel ∧ employerBearsExamTravelAndAccommodationCosts

inductive WorkerRightsExtendedBySection11 where
  | section9WorkingConditions | section10ServicesAndWages | sections32To48

def section11_rightExtended (_right : WorkerRightsExtendedBySection11)
    (personInParagraph1Or2OfWorkerDefinition : Prop) : Prop :=
  personInParagraph1Or2OfWorkerDefinition

def section12_refusalGround (worker reasonableGroundsToBelieveWorkWouldEndangerSelf
    reasonableGroundsToBelieveWorkWouldEndangerAnother : Prop) : Prop :=
  worker ∧ (reasonableGroundsToBelieveWorkWouldEndangerSelf ∨
    reasonableGroundsToBelieveWorkWouldEndangerAnother)

def section13_refusalBarred
    (refusalImmediatelyEndangersAnother conditionsOrdinaryForKindOfWork : Prop) : Prop :=
  refusalImmediatelyEndangersAnother ∨ conditionsOrdinaryForKindOfWork

def section14_replacementWorkBarred (workerExercisingRefusalRight executoryResumptionDecision
    exceptionUnder17Or19SecondParagraph : Prop) : Prop :=
  workerExercisingRefusalRight ∧ ¬ executoryResumptionDecision ∧ ¬ exceptionUnder17Or19SecondParagraph

def section14_refusingWorkerDeemedAtWork (workerExercisingRefusalRight : Prop) : Prop :=
  workerExercisingRefusalRight

def section15_notificationDuty
    (supervisorEmployerOrAgentPresent immediateNotice reasonableStepsToInformPromptly : Prop) :
    Prop :=
  (supervisorEmployerOrAgentPresent → immediateNotice) ∧
    (¬ supervisorEmployerOrAgentPresent → reasonableStepsToInformPromptly)

inductive RefusalReviewRepresentative where
  | healthAndSafetyRepresentative | certifiedAssociationRepresentative | workerChosenByRefusingWorker
  deriving DecidableEq

def section16_reviewRepresentative (healthAndSafetyRepresentativeAvailable
    workersCertifiedAssociationRepresentativeAvailable : Bool) : RefusalReviewRepresentative :=
  if healthAndSafetyRepresentativeAvailable then .healthAndSafetyRepresentative
  else if workersCertifiedAssociationRepresentativeAvailable then .certifiedAssociationRepresentative
  else .workerChosenByRefusingWorker

def section16_notificationTriggersMeetingDuty (supervisorEmployerOrAgentInformed
    convenesAppropriateRepresentativeToReviewSituationAndProposedCorrections : Prop) : Prop :=
  supervisorEmployerOrAgentInformed →
    convenesAppropriateRepresentativeToReviewSituationAndProposedCorrections

def section17_employerMaySeekOtherWorker (refusalMaintained
    employerSideAndRepresentativeAgreeNoDangerJustifyingRefusal
    employerSideAndRepresentativeAgreeGroundsSpecificToOriginalWorker : Prop) : Prop :=
  refusalMaintained ∧
    (employerSideAndRepresentativeAgreeNoDangerJustifyingRefusal ∨
      employerSideAndRepresentativeAgreeGroundsSpecificToOriginalWorker)

def section17_otherWorkerMayAccept
    (informedRefusalRightExercised informedOfReasons : Prop) : Prop :=
  informedRefusalRightExercised ∧ informedOfReasons

inductive InspectorInterventionRequester where
  | worker | representativeOrReplacement | employerOrAgent

def section18_mayRequestInspector (situationExamined workerMaintainsRefusal
    representativeBelievesWorkEndangersWorkerOrAnother employerBelievesNoDangerToWorker
    employerBelievesNoDangerToAnother employerBelievesCorrectionsDispelledDanger : Prop)
    (requester : InspectorInterventionRequester) : Prop :=
  situationExamined ∧
    match requester with
    | .worker => workerMaintainsRefusal
    | .representativeOrReplacement => representativeBelievesWorkEndangersWorkerOrAnother
    | .employerOrAgent =>
      employerBelievesNoDangerToWorker ∨ employerBelievesNoDangerToAnother ∨
        employerBelievesCorrectionsDispelledDanger

def section19_inspectorDeterminationDuty (determinesPromptlyWhetherDangerJustifiesRefusal : Prop) :
    Prop :=
  determinesPromptlyWhetherDangerJustifiesRefusal

inductive InspectorRefusalMeasure where
  | orderResumption | prescribeTemporaryMeasures | requireCorrectionsWithinSpecifiedTime

def section19_inspectorHasListedPower (_measure : InspectorRefusalMeasure) : Prop := True

def section19_employerMaySeekOtherWorker
    (inspectorFindsRefusalGroundsSpecificToOriginalWorker : Prop) : Prop :=
  inspectorFindsRefusalGroundsSpecificToOriginalWorker

def section19_otherWorkerMayAccept (informedRefusalRightExercised informedOfReasons : Prop) : Prop :=
  section17_otherWorkerMayAccept informedRefusalRightExercised informedOfReasons

def section19_decisionRequirements
    (reasonsGiven confirmedInWriting appropriateMethodProvesDeliveryToWorkerRepresentativeAndEmployerSide :
      Prop) : Prop :=
  reasonsGiven ∧ confirmedInWriting ∧ appropriateMethodProvesDeliveryToWorkerRepresentativeAndEmployerSide

end QuebecLaw.OccupationalHealthAndSafety
