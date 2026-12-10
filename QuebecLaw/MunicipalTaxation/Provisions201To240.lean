namespace QuebecLaw.MunicipalTaxation.Provisions201To240


/-- Section 138.9. The five roles that join by filing, in addition to the applicant. Subparagraph 5 is repealed in both editions. -/
def partiesByFiling
    (localMunicipality assessmentBody rollHolder minister case138_1 soughtLesseeOrOccupant : Prop) : Prop :=
  localMunicipality ∨ assessmentBody ∨ rollHolder ∨ (minister ∧ case138_1) ∨ soughtLesseeOrOccupant

/-- Section 138.10. The secretary sends the motion and any accompanying documents to the assessor and non-applicant parties. -/
def mustReceiveMotionCopies
    (assessor party applicant : Prop) : Prop :=
  assessor ∨ (party ∧ ¬ applicant)

/-- Section 140. Minimum report period unless the person required to transmit agrees otherwise. -/
def reportTimeMayBeSet
    (days : Nat) (reporterAgrees : Prop) : Prop :=
  30 ≤ days ∨ reporterAgrees

/-- Section 141. Party agreement or written notice by personal delivery or mail at least 30 days before hearing. Separate summary-decision gate modeled. -/
def hearingNoticeGate
    (partyAgreement writtenPersonalOrPostalNotice : Prop) (noticeDays : Nat) : Prop :=
  partyAgreement ∨ (writtenPersonalOrPostalNotice ∧ 30 ≤ noticeDays)

/-- Section 142. Assessor may delegate an assistant to replace the assessor as witness. -/
def assessorMayDelegateWitness
    (delegateIsAssessorsAssistant : Prop) : Prop :=
  delegateIsAssessorsAssistant

/-- Section 142.1. Written acceptance of the assessor’s recommendation filed in the record removes personal or represented appearance requirement. -/
def appearanceDispensed
    (writtenAcceptanceFiledInRecord : Prop) : Prop :=
  writtenAcceptanceFiledInRecord

/-- Section 143. Tribunal alteration, addition or removal requires the entry issue to have been heard. -/
def alterationSubjectMatterGate
    (entryIssueSubjectOfProceedingHeard : Prop) : Prop :=
  entryIssueSubjectOfProceedingHeard

/-- Section 144. Required correction is gated by possible actual prejudice. -/
def actualPrejudiceGateForDuty
    (errorOrIrregularityMightCauseActualPrejudice : Prop) : Prop :=
  errorOrIrregularityMightCauseActualPrejudice

/-- Section 145. Whole assessment unit used for actual prejudice subject to section 146. -/
def wholeUnitOrdinarilyConsidered
    (separateTaxationSchemeAffected : Prop) : Prop :=
  ¬ separateTaxationSchemeAffected

/-- Section 146. Affected part under a separate taxation scheme displaces section 145’s whole-unit rule. -/
def wholeUnitExceptionApplies
    (errorAffectsPart subjectToSeparateScheme : Prop) : Prop :=
  errorAffectsPart ∧ subjectToSeparateScheme

/-- Section 147. Exact quotient relation for positive rational first-year roll factor, applicable when the Tribunal changes assessed value to prevent actual prejudice. -/
def enteredValueRelation
    (actualValue enteredValue factorNumerator factorDenominator : Nat) : Prop :=
  0 < factorNumerator ∧ 0 < factorDenominator ∧ enteredValue * factorNumerator = actualValue * factorDenominator

/-- Section 147.1. Tribunal deciding a roll alteration must specify effective date. -/
def effectiveDateMustBeSpecified
    (tribunalDecidesRollAlteration : Prop) : Prop :=
  tribunalDecidesRollAlteration

/-- Section 148. Default obligation to pay adverse party costs subject to special reasons and section 148.3. -/
def losingPartyDefaultCosts
    (losingParty specialReasonsDecision withinSection148_3 : Prop) : Prop :=
  losingParty ∧ ¬ specialReasonsDecision ∧ withinSection148_3

/-- Section 148.1. Written application, authorized taxer and two days’ notice. Written contestation separately modeled. -/
def costTaxationRequestGate
    (writtenApplication authorizedTaxer : Prop) (noticeDays : Nat) : Prop :=
  writtenApplication ∧ authorizedTaxer ∧ 2 ≤ noticeDays

/-- Section 148.2. Recourse for covered service providers against retaining party and eligible adverse party. -/
def costRecourseTarget
    (coveredServiceProvider retainedService adversePartyOrderedToPay : Prop) : Prop :=
  coveredServiceProvider ∧ (retainedService ∨ adversePartyOrderedToPay)

/-- Section 148.2.1. Secretary or presidential designee taxes costs under both referenced sections. -/
def authorizedCostTaxer
    (tribunalSecretary presidentialDesignation : Prop) : Prop :=
  tribunalSecretary ∨ presidentialDesignation

/-- Section 148.3. Applicant cost limitation below threshold preserves stenography, stenotyping, recording and related transcription; equality clears this limitation. -/
def costCategoryPermittedAgainstApplicant
    (rollValue threshold : Nat) (depositionRecordingOrTranscription : Prop) : Prop :=
  threshold ≤ rollValue ∨ depositionRecordingOrTranscription

/-- Section 149. Recipients of certified true copy sent by secretary as soon as possible. -/
def decisionCopyRecipient
    (party concernedSchoolServiceCentre concernedSchoolBoard : Prop) : Prop :=
  party ∨ concernedSchoolServiceCentre ∨ concernedSchoolBoard

/-- Section 151. Own-motion correction route before next 1 May after roll deposit. -/
def proposalTimingGate
    (deposit proposal nextMay1 : Nat) : Prop :=
  deposit ≤ proposal ∧ proposal < nextMay1

/-- Section 153. Required notice contents and written form for assessor’s proposal. -/
def proposalNoticeContents
    (written proposedCorrection section154Right exerciseManner timeDetermination : Prop) : Prop :=
  written ∧ proposedCorrection ∧ section154Right ∧ exerciseManner ∧ timeDetermination

/-- Section 154. Later of section 130 expiry and sixty days after ordinary sending or Minister’s receipt in section 126 case. -/
def proposalReviewTimely
    (section130Expiry noticeTrigger application : Nat) : Prop :=
  application < max section130Expiry (noticeTrigger + 60)

/-- Section 155. Three mandatory correction paths. Separate early correction gate uses written consent of required recipients. -/
def assessorMustCorrectProposal
    (timeExpired noReview reviewNoAgreement tribunalPeriodExpired noTribunalProceeding withdrawnBeforeDecision : Prop) : Prop :=
  (timeExpired ∧ noReview) ∨ (reviewNoAgreement ∧ tribunalPeriodExpired ∧ noTribunalProceeding) ∨ withdrawnBeforeDecision

/-- Section 156. Local municipality request and roll-period conditions on vice-president’s report demand. Report deadline and matching proposal window separately modeled. -/
def reportDemandGate
    (municipalityRequests withinRollPeriod : Prop) : Prop :=
  municipalityRequests ∧ withinRollPeriod

/-- Section 157. Pending review or motion bars a proposal subject to withdrawal timing, with factual status supplied. -/
def pendingDisputeCorrectionGate
    (reviewOrMotionPending withdrawnBeforeDecision : Prop) (daysSinceWithdrawal : Nat) : Prop :=
  ¬ reviewOrMotionPending ∨ (withdrawnBeforeDecision ∧ daysSinceWithdrawal ≤ 60)

/-- Section 157.1. Bars the proposal route where an independent Chapter XV alteration is available other than section 174(1). -/
def chapterXVCorrectionProposalGate
    (alterationAvailableUnderChapterXVOtherThan174_1 : Prop) : Prop :=
  ¬ alterationAvailableUnderChapterXVOtherThan174_1

/-- Section 141. Gate for the Tribunal's discretionary summary decision for the applicant. -/
def summaryDecisionGate (assessorRecommends allOtherPartiesAgree noPartyDisagrees
    noticeStatesRecommendationAndProposedDecision : Prop) (noticeDays : Nat) : Prop :=
  assessorRecommends ∧ allOtherPartiesAgree ∧ noPartyDisagrees ∧
    noticeStatesRecommendationAndProposedDecision ∧ 30 ≤ noticeDays

/-- Section 148.1. Contestation notified in writing to the secretary. -/
def costTaxationContestGate (writtenNoticeToSecretary : Prop) (elapsedDays : Nat) : Prop :=
  writtenNoticeToSecretary ∧ elapsedDays ≤ 10

/-- Section 155. Early correction requires written consent of the required notice recipients. -/
def earlyCorrectionGate (beforeReviewDeadline allRequiredRecipientsConsentInWriting : Prop) :
    Prop :=
  beforeReviewDeadline ∧ allRequiredRecipientsConsentInWriting

/-- Section 156. The report and any proposal based on it share the 60-day period. -/
def reportWithinDemandPeriod (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 60

end QuebecLaw.MunicipalTaxation.Provisions201To240
