namespace QuebecLaw.PenalProcedure.JudgmentAndSentence

inductive JudgmentKind where
  | acquittal
  | conviction
  | dismissal
  deriving DecidableEq

inductive CostGround where
  | defendant (convicted fineImposed : Prop)
  | prosecutor (abuse clearlyUnfounded : Prop)
  | deferred (reservedForJudgment : Prop)

/-- Section 218.0.1. Conference on own initiative or party application to discuss efficient trial measures. -/
def pretrialConferenceMayBeOrdered
    (judgeInitiative partyApplication concernsEfficientTrial : Prop) : Prop :=
  (judgeInitiative ∨ partyApplication) ∧ concernsEfficientTrial

/-- Section 218.2. Default division covers named traffic offences deemed uncontested under article 163. -/
def trafficDefaultDivisionApplies
    (highwaySafetyOffence municipalTrafficOrParkingOffence deemedUncontestedUnder163 : Prop) : Prop :=
  (highwaySafetyOffence ∨ municipalTrafficOrParkingOffence) ∧ deemedUncontestedUnder163

/-- Section 218.3. Trial district may be filing district or required plea and payment destination. -/
def defaultTrialDistrictPermitted
    (proceedingsInstitutedThere pleaAndApplicableFineAndCostsDueThere : Prop) : Prop :=
  proceedingsInstitutedThere ∨ pleaAndApplicableFineAndCostsDueThere

/-- Section 218.4. Default hearing in both parties’ absence based on prescribed documents. -/
def documentaryDefaultTrialRecordSatisfied
    (bothDefendantAndProsecutorAbsent statementFiled witnessAttestationFiled serviceAttestationFiled requiredAdditionalItemsFiled noPleaOrPaymentCertificateFiled : Prop) : Prop :=
  bothDefendantAndProsecutorAbsent ∧ statementFiled ∧ witnessAttestationFiled ∧ serviceAttestationFiled ∧ requiredAdditionalItemsFiled ∧ noPleaOrPaymentCertificateFiled

/-- Section 218.5. Judge verifies documents, no plea or payment, age indication for natural person and facial regularity. -/
def defaultFileReviewSatisfied
    (judgeExaminedRequiredMaterial noPleaOrPaymentCertificate naturalPerson nonMinorIndicated facialDetailsValid : Prop) : Prop :=
  judgeExaminedRequiredMaterial ∧ noPleaOrPaymentCertificate ∧ (naturalPerson → nonMinorIndicated) ∧ facialDetailsValid

/-- Section 218.6. Judge may correct clerical error without disadvantaging defendant. -/
def defaultClericalCorrectionAllowed
    (clericalError unfavourableToDefendant : Prop) : Prop :=
  clericalError ∧ ¬ unfavourableToDefendant

/-- Section 218.7. General trial division excluded for proceedings under special default division. -/
def generalTrialDivisionDisplaced
    (trialUnderSpecialDefaultDivision : Prop) : Prop :=
  trialUnderSpecialDefaultDivision

/-- Section 219. Available judgment kinds are acquittal, conviction and dismissal. -/
def judgmentTypeRecognized
    (kind : JudgmentKind) : Prop :=
  kind = .acquittal ∨ kind = .conviction ∨ kind = .dismissal

/-- Section 220. Upon conviction postpone judgment on related other counts unless legislative intent permits another conviction. -/
def otherCountsMustBePostponed
    (multipleCountsSameFacts convicted legislaturePermitsOtherConviction : Prop) : Prop :=
  multipleCountsSameFacts ∧ convicted ∧ ¬ legislaturePermitsOtherConviction

/-- Section 221. Acquittal on charge does not bar proven lesser included offence conviction. -/
def includedOffenceConvictionAvailable
    (acquittedOfGreater includedLesser evidenceEstablishesLesser : Prop) : Prop :=
  acquittedOfGreater ∧ includedLesser ∧ evidenceEstablishesLesser

/-- Section 222. Disposition order executable after 30 days or parties’ waiver. -/
def dispositionOrderExecutable
    (daysAfterOrder : Nat) (partiesWaivedDelay : Prop) : Prop :=
  30 ≤ daysAfterOrder ∨ partiesWaivedDelay

/-- Section 223. Cost grounds for convicted and fined defendant, abusive or clearly unfounded prosecution, or deferred costs. -/
def costAwardAvailable
    (ground : CostGround) : Prop :=
  match ground with | .defendant convicted fineImposed => convicted ∧ fineImposed | .prosecutor abuse clearlyUnfounded => abuse ∨ clearlyUnfounded | .deferred reservedForJudgment => reservedForJudgment

/-- Section 224. Give parties present opportunity to be heard before sentence, costs or other order. -/
def hearingOpportunityBeforeOrderSatisfied
    (eachPresentPartyGivenOpportunity : Prop) : Prop :=
  eachPresentPartyGivenOpportunity

/-- Section 225. Rendered judgment final subject to changes under Code. -/
def postJudgmentChangeAuthorized
    (changeAuthorizedByCode : Prop) : Prop :=
  changeAuthorizedByCode

/-- Section 226. Clerk may record judgment in prescribed minutes. -/
def clerkMayRecordJudgment
    (minutesUseMinisterPrescribedForm : Prop) : Prop :=
  minutesUseMinisterPrescribedForm

/-- Section 227. Judgment date is pronouncement for oral judgment and filing for written judgment or reasons. -/
def judgmentDate
    (pronouncedDay : Nat) (filingDay : Option Nat) (deemedDay : Nat) : Prop :=
  deemedDay = filingDay.getD pronouncedDay

/-- Section 228. Later sentence supplies deemed judgment date, using filing if sentence or reasons written. -/
def laterSentenceJudgmentDate
    (sentenceDay : Nat) (writtenSentenceOrReasonsFiledDay : Option Nat) (deemedDay : Nat) : Prop :=
  deemedDay = writtenSentenceOrReasonsFiledDay.getD sentenceDay

/-- Section 228.1. Ordinary compulsory conviction after uncontested trial, except clear inaccuracy or irregularity outside article 218.6. -/
def uncontestedConvictionRequired
    (deemedUncontested tried clearlyInaccurate noncorrectableIrregularity : Prop) : Prop :=
  deemedUncontested ∧ tried ∧ ¬ clearlyInaccurate ∧ ¬ noncorrectableIrregularity

/-- Section 228.2. Clerk promptly mails conviction notice. -/
def defaultConvictionNoticeSatisfied
    (convicted promptlyNotifiedByMail : Prop) : Prop :=
  convicted → promptlyNotifiedByMail

/-- Section 228.3. Only articles 222 and 225–227 of general judgment division apply in this special division. -/
def generalJudgmentRuleRetained
    (generalArticle : Nat) : Prop :=
  generalArticle = 222 ∨ (225 ≤ generalArticle ∧ generalArticle ≤ 227)

/-- Section 229. Impose sentence within legal limits considering circumstances and offence-related detention. -/
def sentenceWithinStatutoryDuty
    (convicted lawfulRange circumstancesConsidered qualifyingDetentionConsidered : Prop) : Prop :=
  convicted → (lawfulRange ∧ circumstancesConsidered ∧ qualifyingDetentionConsidered)

/-- Section 230. Judge need not sentence for each day of continuing offence if proceedings unduly delayed. -/
def dailySentenceDispensationAvailable
    (continuedMoreThanOneDay judgeSatisfiedProsecutorUndulyDelayed : Prop) : Prop :=
  continuedMoreThanOneDay ∧ judgeSatisfiedProsecutorUndulyDelayed

/-- Section 231. Exceptions to general bar on imprisonment for Québec statutory offences. -/
def prisonPrescriptionExceptionAvailable
    (prescribedInCode contempt expressOverride : Prop) : Prop :=
  prescribedInCode ∨ contempt ∨ expressOverride

/-- Section 232. Default fine from $50 to $2,000. -/
def defaultFineWithinRange
    (noSentenceOtherwisePrescribed : Prop) (fineCents : Nat) : Prop :=
  noSentenceOtherwisePrescribed ∧ 5000 ≤ fineCents ∧ fineCents ≤ 200000

/-- Section 232.1. Legal-person sentence applies to partnership unless law provides otherwise. -/
def legalPersonSentenceExtendsToPartnership
    (legalPersonSentence contraryLaw : Prop) : Prop :=
  legalPersonSentence ∧ ¬ contraryLaw

/-- Section 233. Under-18 fine cap of $500, or $750 for named highway and off-highway Acts. -/
def minorFineWithinCap
    (under18 : Prop) (highwaySafetyOrOffHighwayOffence : Bool) (fineCents : Nat) : Prop :=
  under18 → fineCents ≤ (if highwaySafetyOrOffHighwayOffence then 75000 else 50000)

/-- Section 234. Substitutes $500–$10,000 fine for compulsory prison term for legal person. -/
def legalPersonMandatoryPrisonSubstitution
    (legalPerson compulsoryPrisonPrescribed : Prop) (fineCents : Nat) : Prop :=
  legalPerson ∧ compulsoryPrisonPrescribed ∧ 50000 ≤ fineCents ∧ fineCents ≤ 1000000

/-- Section 235. Where fine has no stated minimum, $50 or half of maximum below $100 rounded down to whole dollar. -/
def defaultMinimumFineCents
    (maximumFineCents : Nat) (minimumCents : Nat) : Prop :=
  minimumCents = (if maximumFineCents < 10000 then 100 * (maximumFineCents / 200) else 5000)

end QuebecLaw.PenalProcedure.JudgmentAndSentence
