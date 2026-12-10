namespace QuebecLaw.PenalProcedure.StatementService

/-- Article 155. Count day or part-day units for an offence continuing more than one day, with single count option. -/
def continuingOffenceCount
    (daysOrParts : Nat) : Nat :=
  daysOrParts

/-- Article 156. Service commences the proceeding. -/
def penalProceedingCommences
    (statementServed : Prop) : Prop :=
  statementServed

/-- Article 157. At-offence service by delivery and ordinary post-offence service. -/
def statementServiceAvailable
    (serviceAtOffence duplicateDeliveredByProsecutorOrAuthorizedIssuer
    laterServiceUnderChapterIDivisionV : Prop) : Prop :=
  (serviceAtOffence ∧ duplicateDeliveredByProsecutorOrAuthorizedIssuer) ∨
    laterServiceUnderChapterIDivisionV

/-- Article 157.1. Ordinary mail deemed served upon prosecutor's receipt of qualifying response, with certified record evidence. -/
def ordinaryMailServiceDeemedComplete
    (mailedAfterOffence pleaReceived paymentInWholeOrPartReceived preliminaryApplicationReceived
    : Prop) : Prop :=
  mailedAfterOffence ∧ (pleaReceived ∨ paymentInWholeOrPartReceived ∨
    preliminaryApplicationReceived)

/-- Article 157.2. Four special warning-statement routes and their respective deadlines. -/
def warningStatementServiceComplies
    (onCommissionByAuthorizedMethod detectionSystemOffence tollParagraph5Offence
    tollParagraph1_3_6Offence compliantLaterService within120Days withinOneYear : Prop) : Prop
    :=
  onCommissionByAuthorizedMethod ∨ (compliantLaterService ∧ (((detectionSystemOffence ∨
    tollParagraph5Offence) ∧ within120Days) ∨ (tollParagraph1_3_6Offence ∧ withinOneYear)))

/-- Article 158. Parking service on vehicle and prompt follow-up notice without deadline change. -/
def parkingServiceByAffixingComplies
    (parkingViolation duplicateConspicuouslyAffixed : Prop) : Prop :=
  parkingViolation ∧ duplicateConspicuouslyAffixed

/-- Article 158.0.1. Special public notice requires failed alternate service and prompt follow-up without deadline change. -/
def vehicleOffencePublicNoticeAvailable
    (detectionSystemOrSection417_2Offence priorServiceAttemptFailed : Prop) : Prop :=
  detectionSystemOrSection417_2Offence ∧ priorServiceAttemptFailed

/-- Article 158.1. At-offence service and prompt notice to specified address, with judicial response to alleged lack of notice. -/
def heavyVehicleServiceComplies
    (coveredOffenceImputableToOwnerOrOperator atOffence
    duplicateDeliveredToCustodianOrController : Prop) : Prop :=
  coveredOffenceImputableToOwnerOrOperator ∧ atOffence ∧
    duplicateDeliveredToCustodianOrController

/-- Article 159. Supplemental parental service, except for parking offences or unknown/unlocatable parents. -/
def parentalServiceRequired
    (parentsKnownAndCanBeFound parkingViolation : Prop) (ageYears : Nat) : Prop :=
  ageYears < 18 ∧ parentsKnownAndCanBeFound ∧ ¬ parkingViolation

/-- Article 159.1. Alternative to trial or continuation, article 12 withdrawals and prior efforts considered. -/
def adaptationProgramPrinciplesComply
    (alternativeEducationPreventionInterventionReparationOrRehabilitation
    processAlreadyUndertaken consideredByProsecutor : Prop) : Prop :=
  alternativeEducationPreventionInterventionReparationOrRehabilitation ∧
    (processAlreadyUndertaken → consideredByProsecutor)

/-- Article 159.2. All statutory gates for discretionary prosecutor offer. -/
def adaptationOfferAvailable
    (beforeJudgment programAvailable sufficientEvidence meetsNeedsDeterminedWithDefendant
    factsAcknowledgedOrNotContested wishesToParticipate proceedingsLegallyAvailable
    informedOfCounselRight writtenDelayWaiver interestsOfJustice : Prop) : Prop :=
  beforeJudgment ∧ programAvailable ∧ sufficientEvidence ∧ meetsNeedsDeterminedWithDefendant ∧
    factsAcknowledgedOrNotContested ∧ wishesToParticipate ∧ proceedingsLegallyAvailable ∧
    informedOfCounselRight ∧ writtenDelayWaiver ∧ interestsOfJustice

/-- Article 159.3. Judge must adjourn after written agreement during proceedings. -/
def adaptationAdjournmentRequired
    (duringProceedings writtenAgreementToParticipate : Prop) : Prop :=
  duringProceedings ∧ writtenAgreementToParticipate

/-- Article 159.4. Termination, resumed proceedings and bar on evidence against participant. -/
def adaptationParticipationEnds
    (consentWithdrawn prosecutorFindsNoncompliance : Prop) : Prop :=
  consentWithdrawn ∨ prosecutorFindsNoncompliance

/-- Article 159.5. Prosecutor must withdraw covered counts under article 12 after qualifying completion. -/
def adaptationCountWithdrawalRequired
    (coveredOffence completedInCompliance partiallyCompletedToProsecutorsSatisfaction : Prop) :
    Prop :=
  coveredOffence ∧ (completedInCompliance ∨ partiallyCompletedToProsecutorsSatisfaction)

/-- Article 160. Plea within 30 days in specified place. -/
def pleaTransmissionComplies
    (guiltyOrNotGuilty sentToPlaceOnStatement : Prop) (daysAfterService : Nat) : Prop :=
  guiltyOrNotGuilty ∧ sentToPlaceOnStatement ∧ daysAfterService ≤ 30

/-- Article 161. Default full payment with guilty plea and exception for contested higher sentence. -/
def guiltyPleaPaymentRequired
    (guiltyPlea greaterThanMinimumRequested contestsSentenceInPlea : Prop) : Prop :=
  guiltyPlea ∧ ¬ (greaterThanMinimumRequested ∧ contestsSentenceInPlea)

/-- Article 162. Full payment deemed guilty without plea or after not guilty before proceedings begin. -/
def guiltyPleaDeemed
    (wholeFineAndCostsTransmitted noPlea previousNotGuiltyPlea beforeProceedingsBegin : Prop) :
    Prop :=
  wholeFineAndCostsTransmitted ∧ (noPlea ∨ (previousNotGuiltyPlea ∧ beforeProceedingsBegin))

/-- Article 163. Specific non-contestation exception distinct from general deemed not-guilty rule. -/
def notContestingDeemed
    (noPlea noPayment divisionIIChapterVI personallyWitnessedByAuthorizedOfficer
    servedUnderArticle157_2 : Prop) (ageAtOffence : Nat) : Prop :=
  noPlea ∧ noPayment ∧ divisionIIChapterVI ∧ personallyWitnessedByAuthorizedOfficer ∧
    servedUnderArticle157_2 ∧ 18 ≤ ageAtOffence

/-- Article 164. Partial payment is security upon later conviction. -/
def partialPaymentTreatedAsSecurity
    (partialPaymentOfFineAndCosts : Prop) : Prop :=
  partialPaymentOfFineAndCosts

/-- Article 165. Deemed judgment at receipt in proceeding district subject to article 166.1. -/
def convictionDeemed
    (actualOrDeemedGuiltyPlea noStatementOfIntentToContestSentence : Prop) : Prop :=
  actualOrDeemedGuiltyPlea ∧ noStatementOfIntentToContestSentence

/-- Article 166. Notice to both parties of conviction and sentence contestation hearing or trial as applicable. -/
def clerkHearingNoticeRequired
    (guiltyAndContestsGreaterSentence actualNotGuiltyPlea : Prop) : Prop :=
  guiltyAndContestsGreaterSentence ∨ actualNotGuiltyPlea

/-- Article 166.1. Special clerk notice despite articles 165–166, except when parties already before judge. -/
def sentencePronouncementNoticeRequired
    (imprisonmentOrProbationRequested partiesBeforeJudge : Prop) : Prop :=
  imprisonmentOrProbationRequested ∧ ¬ partiesBeforeJudge

/-- Article 166.2. Pretrial guilty plea or complete payment including additional costs. -/
def pretrialGuiltyDispositionAvailable
    (beforeTrial guiltyPlea paysWholeFineCostsAndPrescribedAdditionalCosts : Prop) : Prop :=
  beforeTrial ∧ (guiltyPlea ∨ paysWholeFineCostsAndPrescribedAdditionalCosts)

/-- Article 167. Defendant bears proof when the specified facts are disputed. -/
def defendantTransmissionBurdenApplies
    (timelyTransmissionAtSpecifiedPlaceOrApplicablePaymentOrContestFactDisputed : Prop) : Prop
    :=
  timelyTransmissionAtSpecifiedPlaceOrApplicablePaymentOrContestFactDisputed

/-- Article 168. Not-guilty plea does not bar otherwise available preliminary application. -/
def preliminaryApplicationAvailable
    (otherwiseQualified _notGuiltyPleaTransmitted : Prop) : Prop :=
  otherwiseQualified

/-- Article 155. Day-based offences may be described in one count. -/
def continuingOffencesMayShareCount (offenceContinuedMoreThanOneDay : Prop) : Prop :=
  offenceContinuedMoreThanOneDay

/-- Article 157.1. Once deemed served, the service day is receipt by the prosecutor. -/
def ordinaryMailDeemedServiceDay (prosecutorReceiptDay : Nat) : Nat :=
  prosecutorReceiptDay

/-- Article 157.1. A certified extract may attest to the date of receipt. -/
def certifiedExtractAttestsService (recordExtractShowsReceiptDate certifiedByRecordCustodian :
    Prop) : Prop :=
  recordExtractShowsReceiptDate ∧ certifiedByRecordCustodian

/-- Articles 158, 158.0.1 and 158.1. Supplemental notice leaves the procedural deadline unchanged. -/
def deadlineAfterSupplementalNotice (originalDeadline _noticeDate : Nat) : Nat :=
  originalDeadline

/-- Article 158.1. On alleged nonreceipt the court may proceed or order notice and adjourn. -/
def heavyVehicleNonreceiptDispositionAvailable (allegesNonreceipt proceedingOrOrderingNoticeAndAdjournment :
    Prop) : Prop :=
  allegesNonreceipt ∧ proceedingOrOrderingNoticeAndAdjournment

/-- Article 159.4. After the program ends on these grounds, judicial proceedings resume
and information gathered during participation is inadmissible against the defendant. -/
def adaptationTerminationConsequencesComply (participationEndedOnStatutoryGround
    proceedingsResume programInformationExcludedAgainstDefendant : Prop) : Prop :=
  participationEndedOnStatutoryGround →
    proceedingsResume ∧ programInformationExcludedAgainstDefendant

/-- Article 163. The general default is a not-guilty plea unless the specific
non-contestation exception applies. A partial payment does not count as full payment. -/
def notGuiltyPleaDeemed (noPlea noFullPayment nonContestationExceptionApplies : Prop) : Prop :=
  noPlea ∧ noFullPayment ∧ ¬ nonContestationExceptionApplies

/-- Article 165. The deemed disposition occurs upon receipt of the relevant plea or payment. -/
def deemedJudgmentDay (receiptDay : Nat) : Nat :=
  receiptDay

end QuebecLaw.PenalProcedure.StatementService
