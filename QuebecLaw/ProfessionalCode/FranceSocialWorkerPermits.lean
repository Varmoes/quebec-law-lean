namespace QuebecLaw.ProfessionalCode.FranceSocialWorkerPermits

def recognitionArrangement : Nat × List Nat := (20090427, [20091106, 20220422])
def replacedInstrument : String := "C-26, r. 290"
def commencementDate : Nat := 20230720

structure Application where
  qualifyingStateDiplomaIssuedInFrance : Prop
  qualifyingTrainingTakenInFrance : Prop
  supplementaryTrainingCompletedSuccessfully : Prop
  supplementaryTrainingHours : Nat
  trainingProvidedOrRecognizedByOrder : Prop
  trainingCoversQuebecLawRegulationsAndEthics : Prop
  officialElectronicFormSubmitted : Prop
  prescribedFeesIncluded : Prop
  certifiedPhotoIdentificationIncluded : Prop
  certifiedQualificationIncluded : Prop
  proofOfSupplementaryTrainingIncluded : Prop
  relevantDecisionsExist : Prop
  certifiedRelevantDecisionsIncluded : Prop
  pendingProceedingsExist : Prop
  pendingProceedingsDisclosed : Prop
  contactEmailIncluded : Prop

/-- Section 2. The applicant supplies certified decisions and disclosures where applicable. -/
def Application.meetsSelectedConditions (application : Application) : Prop :=
  application.qualifyingStateDiplomaIssuedInFrance ∧
    application.qualifyingTrainingTakenInFrance ∧
    application.supplementaryTrainingCompletedSuccessfully ∧
    application.supplementaryTrainingHours ≤ 17 ∧
    application.trainingProvidedOrRecognizedByOrder ∧
    application.trainingCoversQuebecLawRegulationsAndEthics ∧
    application.officialElectronicFormSubmitted ∧ application.prescribedFeesIncluded ∧
    application.certifiedPhotoIdentificationIncluded ∧ application.certifiedQualificationIncluded ∧
    application.proofOfSupplementaryTrainingIncluded ∧
    (application.relevantDecisionsExist → application.certifiedRelevantDecisionsIncluded) ∧
    (application.pendingProceedingsExist → application.pendingProceedingsDisclosed) ∧
    application.contactEmailIncluded

/-- Section 3. Acknowledgment and notice of any missing documents. -/
def acknowledgmentConforms (daysFromReceipt : Nat)
    (acknowledged documentsMissing applicantInformed : Prop) : Prop :=
  daysFromReceipt ≤ 30 ∧ acknowledged ∧ (documentsMissing → applicantInformed)

/-- Section 4. The clock starts when the applicant supplies proof. -/
def initialDecisionConforms (daysFromProof : Nat) (extensionGranted : Bool)
    (committeeAppointed writtenReasonedNotice trainingUnfulfilled
      notifiedOfConditionDeadlineAndReview : Prop) : Prop :=
  committeeAppointed ∧ writtenReasonedNotice ∧
    daysFromProof ≤ (if extensionGranted then 90 else 60) ∧
    (trainingUnfulfilled → notifiedOfConditionDeadlineAndReview)

/-- Section 5. The board's review committee has distinct membership. -/
def reviewRequestConforms (daysFromDecisionReceipt : Nat)
    (written sentToSecretary statesGrounds reviewCommitteeAppointed disjointCommittees : Prop) :
    Prop :=
  daysFromDecisionReceipt ≤ 30 ∧ written ∧ sentToSecretary ∧ statesGrounds ∧
    reviewCommitteeAppointed ∧ disjointCommittees

/-- Section 6. Written particulars of the review meeting. -/
def reviewNoticeConforms (daysBeforeMeeting : Nat)
    (secretarySentWrittenNotice dateTimeAndPlaceGiven : Prop) : Prop :=
  15 ≤ daysBeforeMeeting ∧ secretarySentWrittenNotice ∧ dateTimeAndPlaceGiven

/-- Section 7. The caller supplies the count in working days. -/
def observationsConform (workingDaysBeforeMeeting : Nat) (written sentToSecretary : Prop) : Prop :=
  2 ≤ workingDaysBeforeMeeting ∧ written ∧ sentToSecretary

/-- Section 8. Review decision clock on receipt of the request. -/
def reviewDecisionConforms (daysFromRequestReceipt : Nat) (reviewed writtenReasoned : Prop) :
    Prop :=
  daysFromRequestReceipt ≤ 60 ∧ reviewed ∧ writtenReasoned

/-- Section 9. Delivery runs from the meeting at which the decision was rendered. -/
def finalReviewDeliveryConforms (daysFromDecisionMeeting : Nat) (sentToApplicant : Prop) : Prop :=
  daysFromDecisionMeeting ≤ 30 ∧ sentToApplicant

inductive ApplicableRules where
  | former
  | currentWithAdaptations
  | current
  deriving DecidableEq, Repr

/-- Section 10. Dates use the YYYYMMDD representation. -/
def rulesForApplication (receiptDate : Nat) (writtenRequestForCurrentRules : Bool) :
    ApplicableRules :=
  if receiptDate < commencementDate then
    if writtenRequestForCurrentRules then .currentWithAdaptations else .former
  else .current

end QuebecLaw.ProfessionalCode.FranceSocialWorkerPermits
