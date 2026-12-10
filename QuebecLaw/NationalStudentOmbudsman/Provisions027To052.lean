/-! Partial models for P-32.01 archive positions 27–52. -/

namespace QuebecLaw.NationalStudentOmbudsman.Provisions027To052

/-- Section 27. Referral after dissatisfaction or expiry of 15 working days without processing. -/
def regionalReferralAvailable (applies : Prop) (dissatisfied unresolved : Prop) (workingDaysAfterReceipt : Nat) : Prop :=
  applies ∧ (dissatisfied ∨ (unresolved ∧ 15 ≤ workingDaysAfterReceipt))

/-- Section 28. Adapted procedure for listed private education services and related follow-up. -/
def privateInstitutionProcedureApplies (applies : Prop) (coveredEducationCategory relatedServicesOrBullyingViolenceFollowup : Prop) : Prop :=
  applies ∧ (coveredEducationCategory ∧ relatedServicesOrBullyingViolenceFollowup)

/-- Section 29. Regulatory power over filing or processing in Division I. -/
def ministerMayRegulateLocalComplaintTerms (applies : Prop) (ministerialRegulation concernsFilingOrProcessing : Prop) : Prop :=
  applies ∧ (ministerialRegulation ∧ concernsFilingOrProcessing)

/-- Section 30. Regional ombudsman assists and informs of companion choice through all steps. -/
def assistanceAndCompanionNoticeDuty (applies : Prop) (personRequiresComplaintAssistance : Prop) : Prop :=
  applies ∧ (personRequiresComplaintAssistance)

/-- Section 31. Written complaint addressed to regional ombudsman. -/
def regionalFilingRequirementsMet (applies : Prop) (written addressedToRegionalOmbudsman regulatoryTermsMet : Prop) : Prop :=
  applies ∧ (written ∧ addressedToRegionalOmbudsman ∧ regulatoryTermsMet)

/-- Section 32. Parallel proceeding and adequate alternative remedy routes. -/
def parallelProceedingDiscretionAvailable (applies : Prop) (circumstancesWarrant complainantBroughtAdjudicativeProceeding sameFacts similarRelief : Prop) : Prop :=
  applies ∧ (circumstancesWarrant ∧ complainantBroughtAdjudicativeProceeding ∧ sameFacts ∧ similarRelief)

/-- Section 32. Parallel proceeding and adequate alternative remedy routes. -/
def alternativeProceedingRefusalAvailable (applies : Prop) (adequateAlternativeProceeding reasonablyTimely : Prop) : Prop :=
  applies ∧ (adequateAlternativeProceeding ∧ reasonablyTimely)

/-- Section 33. Discretionary bypass of local procedures on listed grounds. -/
def mayExamineDespiteSkippedSteps (applies : Prop) (priorStepsNotFollowed priorStepsWouldNotAdequatelyCorrect priorDelayMakesInterventionUnnecessary concernsSexualViolence : Prop) : Prop :=
  applies ∧ (priorStepsNotFollowed ∧ (priorStepsWouldNotAdequatelyCorrect ∨ priorDelayMakesInterventionUnnecessary ∨ concernsSexualViolence))

/-- Section 34. Summary dismissal and consensual suspension. -/
def summaryDismissalPermitted (applies : Prop) (summaryExamination frivolousVexatiousOrBadFaith : Prop) : Prop :=
  applies ∧ (summaryExamination ∧ frivolousVexatiousOrBadFaith)

/-- Section 34. Summary dismissal and consensual suspension. -/
def prematureComplaintSuspensionPermitted (applies : Prop) (complainantConsents interventionConsideredPremature : Prop) : Prop :=
  applies ∧ (complainantConsents ∧ interventionConsideredPremature)

/-- Section 35. Written reasoned notice and alternate proceeding identified as applicable. -/
def complaintDispositionNoticeCompliant (applies : Prop) (refusesOrTerminates notifiedInWritingWithoutDelay reasonsGiven alternativeProceedingGround proceedingIdentified : Prop) : Prop :=
  applies ∧ (refusesOrTerminates ∧ notifiedInWritingWithoutDelay ∧ reasonsGiven ∧ (alternativeProceedingGround → proceedingIdentified))

/-- Section 36. Institution notified and promptly sends information. -/
def examinationInformationExchangeCompliant (applies : Prop) (regionalOmbudsmanExamines institutionInformed institutionSentHeldInformationWithoutDelay : Prop) : Prop :=
  applies ∧ (regionalOmbudsmanExamines ∧ institutionInformed ∧ institutionSentHeldInformationWithoutDelay)

/-- Section 37. Prompt referral with interference and objection exceptions. -/
def sexualViolenceComplaintMustBeSent (applies : Prop) (sexualViolenceComplaint reasonableInvestigationInterferenceGrounds complainantObjects : Prop) : Prop :=
  applies ∧ (sexualViolenceComplaint ∧ ¬ reasonableInvestigationInterferenceGrounds ∧ ¬ complainantObjects)

/-- Section 38. Regional investigation or delegation to authorized investigator. -/
def complaintInvestigationAvailable (applies : Prop) (duringExamination expedient investigatorAuthorizedByNational investigatorIsRegional : Prop) : Prop :=
  applies ∧ (duringExamination ∧ ((investigatorIsRegional ∧ expedient) ∨ investigatorAuthorizedByNational))

/-- Section 39. Incorporates section 26 with necessary modifications. -/
def section26AppliesToRegionalComplaint (applies : Prop) (processedByRegionalOmbudsman : Prop) : Prop :=
  applies ∧ (processedByRegionalOmbudsman)

/-- Section 40. Consent of all concerned in writing. -/
def agreementAttemptMeetingPermitted (applies : Prop) (useful circumstancesPermit complainantWrittenConsent otherConcernedWrittenConsent : Prop) : Prop :=
  applies ∧ (useful ∧ circumstancesPermit ∧ complainantWrittenConsent ∧ otherConcernedWrittenConsent)

/-- Section 41. Regulatory power for regional complaint processing. -/
def ministerMayRegulateRegionalComplaintTerms (applies : Prop) (ministerialRegulation relatesToRegionalProcessing : Prop) : Prop :=
  applies ∧ (ministerialRegulation ∧ relatesToRegionalProcessing)

/-- Section 42. Urgent handling of such complaints. -/
def urgentProcessingRequired (applies : Prop) (complaintConcernsSexualViolence : Prop) : Prop :=
  applies ∧ (complaintConcernsSexualViolence)

/-- Section 43. Required notice to parent below 14 and discretionary notice with older student's consent. -/
def legalServicesParentNoticeRequired (applies : Prop) (coveredComplaint : Prop) (studentAge : Nat) : Prop :=
  applies ∧ (coveredComplaint ∧ studentAge < 14)

/-- Section 43. Required notice to parent below 14 and discretionary notice with older student's consent. -/
def legalServicesParentNoticePermittedForOlderStudent (applies : Prop) (coveredComplaint studentConsents : Prop) (studentAge : Nat) : Prop :=
  applies ∧ (coveredComplaint ∧ studentConsents ∧ 14 ≤ studentAge)

/-- Section 44. Separate 20-, five- and ten-working-day periods, and 25-day delay notification adjusted by statutory suspension. -/
def regionalExaminationTimely (applies : Prop) (completed : Prop) (workingDaysFromReceipt : Nat) : Prop :=
  applies ∧ (completed ∧ workingDaysFromReceipt ≤ 20)

/-- Section 44. Separate 20-, five- and ten-working-day periods, and 25-day delay notification adjusted by statutory suspension. -/
def nationalElectionTimely (applies : Prop) (informedRegional : Prop) (workingDaysFromReferral : Nat) : Prop :=
  applies ∧ (informedRegional ∧ workingDaysFromReferral ≤ 5)

/-- Section 44. Separate 20-, five- and ten-working-day periods, and 25-day delay notification adjusted by statutory suspension. -/
def nationalExaminationTimely (applies : Prop) (completed : Prop) (workingDaysFromElection : Nat) : Prop :=
  applies ∧ (completed ∧ workingDaysFromElection ≤ 10)

/-- Section 44. Separate 20-, five- and ten-working-day periods, and 25-day delay notification adjusted by statutory suspension. -/
def processingDelayNoticeRequired (applies : Prop) (notComplete : Prop) (elapsedWorkingDays verifiedSuspensionExtension : Nat) : Prop :=
  applies ∧ (notComplete ∧ 25 + verifiedSuspensionExtension ≤ elapsedWorkingDays)

/-- Section 45. Written response to both recipients within ten working days. -/
def institutionResponseTimely (applies : Prop) (writtenToComplainantAndRegionalOmbudsman intendedActionStated reasonsForAnyRefusal : Prop) (workingDaysAfterReceipt : Nat) : Prop :=
  applies ∧ (writtenToComplainantAndRegionalOmbudsman ∧ intendedActionStated ∧ reasonsForAnyRefusal ∧ workingDaysAfterReceipt ≤ 10)

/-- Section 46. Report information sent absent interference grounds. -/
def reportInformationReferralRequired (applies : Prop) (couldShowSexualViolenceAgainstStudent regionalInstitution reasonableInvestigationInterferenceGrounds : Prop) : Prop :=
  applies ∧ (couldShowSexualViolenceAgainstStudent ∧ regionalInstitution ∧ ¬ reasonableInvestigationInterferenceGrounds)

/-- Section 47. Confidentiality generally, with separate permissive disclosure to two authorities. -/
def reporterIdentityConfidentialityRequired (applies : Prop) (identifiesReporter reporterConsents : Prop) : Prop :=
  applies ∧ (identifiesReporter ∧ ¬ reporterConsents)

/-- Section 47. Confidentiality generally, with separate permissive disclosure to two authorities. -/
def reporterIdentityMayBeSentToAuthority (applies : Prop) (youthProtectionDirector policeForceConcerned : Prop) : Prop :=
  applies ∧ (youthProtectionDirector ∨ policeForceConcerned)

/-- Section 48. Inspector status for statutory functions. -/
def inspectionStatusAvailable (applies : Prop) (chapterFunctions regionalOmbudsman authorizedByNationalOmbudsman : Prop) : Prop :=
  applies ∧ (chapterFunctions ∧ (regionalOmbudsman ∨ authorizedByNationalOmbudsman))

/-- Section 49. Abstract legal inspection authority. -/
def inspectionEntryAuthority (applies : Prop) (authorizedInspector reasonableTime statutorilyCoveredPremises : Prop) : Prop :=
  applies ∧ (authorizedInspector ∧ reasonableTime ∧ statutorilyCoveredPremises)

/-- Section 50. Identity and certificate upon request, and good-faith bar to proceedings. -/
def inspectorProofRequired (applies : Prop) (inspector requestedIdentification : Prop) : Prop :=
  applies ∧ (inspector ∧ requestedIdentification)

/-- Section 50. Identity and certificate upon request, and good-faith bar to proceedings. -/
def inspectorProceedingsBarred (applies : Prop) (inspector goodFaith exercisingFunctions : Prop) : Prop :=
  applies ∧ (inspector ∧ goodFaith ∧ exercisingFunctions)

/-- Section 51. Commissioner powers and immunity except imprisonment. -/
def investigatorHasCommissionerStatus (applies : Prop) (investigation ombudsmanOrSpecificallyAuthorized : Prop) : Prop :=
  applies ∧ (investigation ∧ ombudsmanOrSpecificallyAuthorized)

/-- Section 52. Bars compelled evidence and statutory access or correction of covered information, subject to independently verified applicability. -/
def compelledDisclosureBar (applies : Prop) (statutoryOfficeholderOrStaff informationObtainedInFunctions testimonyOrDocument : Prop) : Prop :=
  applies ∧ (statutoryOfficeholderOrStaff ∧ informationObtainedInFunctions ∧ testimonyOrDocument)

/-- Section 52. Bars compelled evidence and statutory access or correction of covered information, subject to independently verified applicability. -/
def accessAndCorrectionBar (applies : Prop) (informationObtainedInFunctions requestedAccessOrCorrection : Prop) : Prop :=
  applies ∧ (informationObtainedInFunctions ∧ requestedAccessOrCorrection)

end QuebecLaw.NationalStudentOmbudsman.Provisions027To052
