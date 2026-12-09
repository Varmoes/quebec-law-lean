namespace QuebecLaw.DisclosureReprisals

/-- P-33.01, s. 9. The default period runs from appointment. -/
def disclosureReprisalMediationMayContinue
    (partiesAgreedToDifferentDuration : Bool) (daysSinceMediatorAppointed : Nat) : Bool :=
  partiesAgreedToDifferentDuration || (daysSinceMediatorAppointed ≤ 30)

/-- P-33.01, s. 10. Party consent removes this particular evidentiary bar. -/
def disclosureMediationEvidenceBarApplies
    (saidOrWrittenDuringMediation adjudicativeForum partiesConsent : Bool) : Bool :=
  saidOrWrittenDuringMediation && adjudicativeForum && !partiesConsent

def disclosureMediationInformationMustRemainConfidential
    (verbalOrWrittenInformationCollectedByMediator : Bool) : Bool :=
  verbalOrWrittenInformationCollectedByMediator

def disclosureMediatorProtectedFromCompulsion
    (coveredInformationOrDocument adjudicativeForum penalMatter
      courtFindsProofNecessaryForFullAndCompleteDefence : Bool) : Bool :=
  coveredInformationOrDocument && adjudicativeForum &&
    !(penalMatter && courtFindsProofNecessaryForFullAndCompleteDefence)

def disclosureMediationDocumentPublicAccessBarApplies
    (documentMadeOrObtainedInExerciseOfMediationFunctions : Bool) : Bool :=
  documentMadeOrObtainedInExerciseOfMediationFunctions

/-- P-33.01, s. 11. Representation is discretionary and can extend to an appropriate
recourse outside the Administrative Labour Tribunal. -/
def publicProtectorMayRepresentDisclosureComplainant
    (partiesRefusedMediation noSettlementAtEndOfMediation appropriateRecourseBeforeCourt : Bool) :
    Bool :=
  (partiesRefusedMediation || noSettlementAtEndOfMediation) && appropriateRecourseBeforeCourt

/-- P-33.01, s. 12. Prompt referral is required with consent for covered complaints. -/
def publicProtectorMustReferEmploymentOrTrainingComplaintWithoutDelay
    (complaintConcernsEmploymentOrTraining complainantConsents
      partiesRefusedMediation noSettlementAtEndOfMediation : Bool) : Bool :=
  complaintConcernsEmploymentOrTraining && complainantConsents &&
    (partiesRefusedMediation || noSettlementAtEndOfMediation)

/-- P-33.01, s. 13. Applicable definitions and territorial scope are supplied together. -/
def disclosureEmploymentTrainingSubdivisionApplies
    (employeeWithinLabourStandardsDefinitionsAndScope traineeWithinTraineeActDefinitionAndScope :
      Bool) : Bool :=
  employeeWithinLabourStandardsDefinitionsAndScope || traineeWithinTraineeActDefinitionAndScope

inductive DisclosureEmploymentReprisalActor where
  | employerOrAgent | educationalInstitutionOrAgent | professionalOrderOrAgent | other
  deriving DecidableEq, Repr

/-- P-33.01, s. 14. A later refusal received from the Public Protector restarts
the 90-day period. Without a received refusal, awareness supplies the date. -/
def disclosureEmploymentComplaintClockStart
    (reprisalOrThreatAwarenessDay : Nat) (publicProtectorRefusalReceiptDay : Option Nat) : Nat :=
  max reprisalOrThreatAwarenessDay
    (publicProtectorRefusalReceiptDay.getD reprisalOrThreatAwarenessDay)

def disclosureEmploymentComplaintTimely
    (filingDay reprisalOrThreatAwarenessDay : Nat) (publicProtectorRefusalReceiptDay : Option Nat) :
    Bool :=
  let receivedByFiling := publicProtectorRefusalReceiptDay.filter (· ≤ filingDay)
  let start := disclosureEmploymentComplaintClockStart reprisalOrThreatAwarenessDay receivedByFiling
  (start ≤ filingDay) && (filingDay ≤ start + 90)

def disclosureEmploymentComplaintActorCovered
    (trainee : Bool) (actor : DisclosureEmploymentReprisalActor) : Bool :=
  match actor with
  | .employerOrAgent => true
  | .educationalInstitutionOrAgent | .professionalOrderOrAgent => trainee
  | .other => false

def disclosureEmploymentComplaintRequirementsMet
    (withinEmploymentTrainingSubdivision believesVictimOfReprisalOrThreatUnderSection3
      actorCovered filingTimely complainantFiledOrRepresentativeHasWrittenConsent : Bool) : Bool :=
  withinEmploymentTrainingSubdivision && believesVictimOfReprisalOrThreatUnderSection3 &&
    actorCovered && filingTimely && complainantFiledOrRepresentativeHasWrittenConsent

/-- P-33.01, s. 15. The presumption is rebuttable and limited to the specified reprisals. -/
def disclosureReprisalPresumptionApplies
    (madeDisclosure cooperatedInAuditOrInvestigationUnder3FirstParagraph exercisedRightUnderAct
      allegesReprisalUnder4FirstParagraphSubparagraph1 : Bool) : Bool :=
  (madeDisclosure || cooperatedInAuditOrInvestigationUnder3FirstParagraph || exercisedRightUnderAct) &&
    allegesReprisalUnder4FirstParagraphSubparagraph1

def disclosureReprisalPresumptionRebutted
    (presumptionApplies authorProvedOtherGoodAndSufficientReason : Bool) : Bool :=
  presumptionApplies && authorProvedOtherGoodAndSufficientReason

/-- P-33.01, s. 16. -/
def tribunalPresidentMustDirectUrgentDisclosureRecourse
    (recourseUnderAct concernsAllegedDismissal presidentConsidersPrimaFacieWellFounded : Bool) :
    Bool :=
  recourseUnderAct && concernsAllegedDismissal && presidentConsidersPrimaFacieWellFounded

/-- P-33.01, s. 17. The cross-references import applicable employee-right recourse
provisions with necessary adaptations. -/
def adaptedLabourRecourseProvisionsApply (tribunalRecourseProvidedByAct : Bool) : Bool :=
  tribunalRecourseProvidedByAct

inductive DisclosureTribunalRemedy where
  | employeeLossOfEmploymentIndemnity (employerToPayEmployeeForEmploymentLoss : Bool)
  | psychologicalSupport (supportNeededByEmployeeOrTrainee reasonablePeriodFixed : Bool)
  | reinstatement (domesticOrExclusiveCaregiverInEmployersDwelling : Bool)
  | other

def disclosureTribunalAdditionalRemedyAuthorized
    (tribunalConsidersFairAndReasonableInAllCircumstances : Bool)
    (remedy : DisclosureTribunalRemedy) : Bool :=
  tribunalConsidersFairAndReasonableInAllCircumstances &&
    match remedy with
    | .employeeLossOfEmploymentIndemnity qualifies => qualifies
    | .psychologicalSupport needed reasonablePeriod => needed && reasonablePeriod
    | .reinstatement excluded => !excluded
    | .other => true

end QuebecLaw.DisclosureReprisals
