namespace QuebecLaw.MunicipalTaxation.Provisions161To200

/-- F-2.1, s. 124: Interested person may seek review concerning entry or absence of entry. -/
def AssessmentRollReviewInterestedPersonStanding (hasInterest inCorrectnessExistenceOrAbsenceOfPropertyEntry : Prop) : Prop :=
  hasInterest ∧ inCorrectnessExistenceOrAbsenceOfPropertyEntry

/-- F-2.1, s. 125: Specified institution reviewing another's property must raise a question of law. -/
def InstitutionalAssessmentReviewQuestionOfLawGate (listedInstitution propertyEnteredInInstitutionName basedOnQuestionOfLaw : Prop) : Prop :=
  listedInstitution → (propertyEnteredInInstitutionName ∨ basedOnQuestionOfLaw)

/-- F-2.1, s. 126: Minister may review entry underlying qualifying Government payment. -/
def MinisterAssessmentReviewOfGovernmentPaymentEntryAvailable (entryUsedToComputePaymentUnderSections210Or254Or257 : Prop) : Prop :=
  entryUsedToComputePaymentUnderSections210Or254Or257

/-- F-2.1, s. 128: Application states grounds and relief briefly. -/
def AssessmentReviewApplicationGroundsAndReliefSatisfied (brieflyStatesGrounds brieflyStatesConclusionsSought : Prop) : Prop :=
  brieflyStatesGrounds ∧ brieflyStatesConclusionsSought

/-- F-2.1, s. 129: Deemed nonfiling if statutory form not used. -/
def AssessmentReviewApplicationDeemedUnfiledForWrongForm (usesPrescribedForm : Prop) : Prop :=
  ¬ usesPrescribedForm

/-- F-2.1, s. 130: Ordinary deadline is before May 1 following commencement. -/
def AssessmentReviewOrdinaryDeadlineSatisfied (filedBeforeMay1FollowingRollCommencement : Prop) : Prop :=
  filedBeforeMay1FollowingRollCommencement

/-- F-2.1, s. 131: Special deadline from late-February notice handling. -/
def AssessmentReviewLateFebruaryNoticeDeadlineSatisfied (coveredNoticeSentAfterLastDayOfFebruary filedBeforeExpiryOfSixtyDaysFromSending : Prop) : Prop :=
  coveredNoticeSentAfterLastDayOfFebruary ∧ filedBeforeExpiryOfSixtyDaysFromSending

/-- F-2.1, s. 131.1: Minister's 60-day window for qualifying late demand and missing extract. -/
def MinisterAssessmentReviewLateGovernmentDemandDeadlineSatisfied (coveredDemandReceivedAfterLastDayOfFebruary extractNotReceivedBeforeMarch1 : Prop) (daysSinceDemandReceived : Nat) : Prop :=
  coveredDemandReceivedAfterLastDayOfFebruary ∧ extractNotReceivedBeforeMarch1 ∧ daysSinceDemandReceived ≤ 60

/-- F-2.1, s. 131.2: Review for unmade alteration in event fiscal year or following fiscal year. -/
def AssessmentReviewOmittedAlterationFiscalYearsAvailable (eventJustifiesAlteration assessorFailsToAlter inEventFiscalYear inFollowingFiscalYear : Prop) : Prop :=
  eventJustifiesAlteration ∧ assessorFailsToAlter ∧ (inEventFiscalYear ∨ inFollowingFiscalYear)

/-- F-2.1, s. 132: Uses later of ordinary May or notice deadline for covered alteration. -/
def AssessmentReviewOrdinaryAlterationDeadlineSatisfied (coveredAlterationReview filedBeforeMay1FollowingRollCommencement filedBeforeSixtyFirstDayAfterNotice : Prop) : Prop :=
  coveredAlterationReview ∧ (filedBeforeMay1FollowingRollCommencement ∨ filedBeforeSixtyFirstDayAfterNotice)

/-- F-2.1, s. 133: Sixty days from prescribed sending for replacement roll. -/
def AssessmentReviewReplacementRollDeadlineSatisfied (replacementRollUnder183 : Prop) (daysSinceRequiredSending : Nat) : Prop :=
  replacementRollUnder183 ∧ daysSinceRequiredSending ≤ 60

/-- F-2.1, s. 134: Length of special period for tardy notice, including website exception. -/
def assessmentReviewTardyNoticeWindowDays (meetsWebsitePublicationRule : Bool) (rollValueDollars : Nat) : Nat :=
  if meetsWebsitePublicationRule then 60 else if 3000000 ≤ rollValueDollars then 120 else 60

/-- F-2.1, s. 134.1: Sixty-day extension after qualifying irresistible force ceases. -/
def AssessmentReviewIrresistibleForceExtensionSatisfied (irresistibleForcePreventedTimelyFiling circumstancesCeased : Prop) (daysSinceCessation : Nat) : Prop :=
  irresistibleForcePreventedTimelyFiling ∧ circumstancesCeased ∧ daysSinceCessation ≤ 60

/-- F-2.1, s. 135: Filing at proper office with duly completed prescribed form. -/
def AssessmentReviewFilingFormAndVenueSatisfied (prescribedFormDulyFilled filedAtProperOffice : Prop) : Prop :=
  prescribedFormDulyFilled ∧ filedAtProperOffice

/-- F-2.1, s. 135.1: Local clerk forwards qualifying agreement-based filing. -/
def LocalClerkAssessmentReviewForwardingDutyTriggered (filedUnder196Point1Agreement localMunicipalityLacksAssessmentJurisdiction : Prop) : Prop :=
  filedUnder196Point1Agreement ∧ localMunicipalityLacksAssessmentJurisdiction

/-- F-2.1, s. 136: Assessment clerk must forward form and accompaniments promptly. -/
def AssessmentClerkMustForwardFormToAssessor (applicationFiledWithAssessmentClerk formReceivedFromLocalClerk : Prop) : Prop :=
  applicationFiledWithAssessmentClerk ∨ formReceivedFromLocalClerk

/-- F-2.1, s. 137: Copy to roll-named person when review brought by another. -/
def AssessmentClerkMustSendCopyToRollNamedPerson (applicantIsRollNamedPerson : Prop) : Prop :=
  ¬ applicantIsRollNamedPerson

/-- F-2.1, s. 138.1: Minister notice when qualifying alteration would require Government payment. -/
def AssessmentClerkMustNotifyMinisterOfGovernmentPaymentEffect (alterationForApplicantWouldRequireGovernmentPaymentUnderCoveredSection : Prop) : Prop :=
  alterationForApplicantWouldRequireGovernmentPaymentUnderCoveredSection

/-- F-2.1, s. 138.2: Notice to person proposed for lessee or occupant roll entry. -/
def AssessmentClerkMustNotifyProposedThirdPartyOccupant (reviewSeeksThirdPartyListedAsLesseeOrOccupant : Prop) : Prop :=
  reviewSeeksThirdPartyListedAsLesseeOrOccupant

/-- F-2.1, s. 138.2.1: Assessment officer can perform listed clerk functions by body decision. -/
def AssessmentOfficerMayPerformClerkNoticeFunctions (assessmentBodySoDecides assessorIsOfficerOfBody : Prop) : Prop :=
  assessmentBodySoDecides ∧ assessorIsOfficerOfBody

/-- F-2.1, s. 138.3: Written proposal or reasoned refusal within applicable time. -/
def AssessmentAssessorReviewWrittenResponseSatisfied (writtenProposalToAlter writtenNoProposalWithReasons sentWithinApplicableDeadline : Prop) : Prop :=
  (writtenProposalToAlter ∨ writtenNoProposalWithReasons) ∧ sentWithinApplicableDeadline

/-- F-2.1, s. 138.4: Timely written agreement with effective date where no Tribunal proceeding. -/
def AssessmentRollAlterationAgreementConditionsSatisfied (noTribunalProceeding writtenAgreement specifiesEffectiveDate withinApplicableDeadline : Prop) : Prop :=
  noTribunalProceeding ∧ writtenAgreement ∧ specifiesEffectiveDate ∧ withinApplicableDeadline

/-- F-2.1, s. 138.5: Tribunal proceeding on same matter absent agreement. -/
def AssessmentReviewSameSubjectTribunalProceedingGate (applicationForReviewFiled noAgreementUnder138Point4 sameSubjectMatter : Prop) : Prop :=
  applicationForReviewFiled ∧ noAgreementUnder138Point4 ∧ sameSubjectMatter

/-- F-2.1, s. 138.5.1: Certain direct Tribunal proceedings require preliminary acts and signed attestation. -/
def AssessmentDirectTribunalValueChallengePositiveGate (coveredApplicantAndImmovable requiredPreliminaryActsPerformed signedAttestationAccompaniesMotion : Prop) : Prop :=
  coveredApplicantAndImmovable ∧ requiredPreliminaryActsPerformed ∧ signedAttestationAccompaniesMotion

end QuebecLaw.MunicipalTaxation.Provisions161To200
