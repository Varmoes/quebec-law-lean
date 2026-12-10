/-! Historical model of the original 2004 Bureau rules, sections 69–91. -/
namespace QuebecLaw.FinancialSector.HistoricalBureauEvidenceAndDecisions

structure ReviewOrderFactors where
  originalDecisionProcess : Prop
  priorOpportunityToBeHeardAndContestEvidence : Prop
  naturalJusticeAndFairness : Prop
  recordPermitsReconstruction : Prop

def ReviewOrderFactors.considered (facts : ReviewOrderFactors) : Prop :=
  facts.originalDecisionProcess ∧ facts.priorOpportunityToBeHeardAndContestEvidence ∧
    facts.naturalJusticeAndFairness ∧ facts.recordPermitsReconstruction

inductive HearingStage where
  | firstInstance (applicantAdvocateFirst : Prop)
  | review (tribunalDeterminedOrder : Prop) (factors : ReviewOrderFactors)

def HearingStage.orderCompliant : HearingStage → Prop
  | .firstInstance first => first
  | .review determined factors => determined ∧ factors.considered

inductive LegalSource where
  | quebecLawInForce (judiciallyNoticed : Prop)
  | unpublishedStatutoryInstrument (pleaded : Prop)
  | otherCanadianOrForeignLaw (judiciallyNoticed withinJurisdiction : Prop)

def LegalSource.compliant : LegalSource → Prop
  | .quebecLawInForce noticed | .unpublishedStatutoryInstrument noticed => noticed
  | .otherCanadianOrForeignLaw noticed withinJurisdiction => noticed → withinJurisdiction

def chairConsiderationCompliant
    (extendsOrWithdrawsForDelay partiesCircumstancesAndInterestsConsidered : Prop) : Prop :=
  extendsOrWithdrawsForDelay → partiesCircumstancesAndInterestsConsidered

def correctionNoticeCompliant (correctionMade copyImmediatelySentToInterestedParties : Prop) :
    Prop :=
  correctionMade → copyImmediatelySentToInterestedParties

/-- Section 69. Witness requires oath or solemn affirmation. -/
def witnessMayTestify
    (swornOrSolemnAffirmation : Prop) : Prop :=
  swornOrSolemnAffirmation

/-- Section 70. Person present and called answers as if duly summoned. -/
def presentPersonRequiredToAnswer
    (presentAtHearing requiredToTestify : Prop) : Prop :=
  presentAtHearing ∧ requiredToTestify

/-- Section 71. Witness testimony outside other witnesses' presence. -/
def witnessSeparationMayBeOrdered
    (orderOnTribunalInitiativeOrPartyRequest : Prop) : Prop :=
  orderOnTribunalInitiativeOrPartyRequest

/-- Section 72. Party may present relevant evidence. -/
def mayPresentEvidence
    (relevantToDeterminingPartysRightsOrObligations : Prop) : Prop :=
  relevantToDeterminingPartysRightsOrObligations

/-- Section 73. Applicant first at first instance. On review Tribunal determines order with four factors. -/
def presentationOrderCompliant
    (route : HearingStage) : Prop :=
  route.orderCompliant

/-- Section 74. Tribunal may require prior communication as admission condition. -/
def conditionalAdmissionCompliant
    (priorCommunicationConditionImposed conditionSatisfied : Prop) : Prop :=
  priorCommunicationConditionImposed → conditionSatisfied

/-- Section 75. Tribunal not bound by ordinary civil evidence rules. -/
def ordinaryCivilEvidenceRulesNotMandatory
    (appliesOriginalRules : Prop) : Prop :=
  appliesOriginalRules

/-- Section 76. Fundamental rights breach and disrepute test for excluding evidence. -/
def rightsViolationEvidenceMayBeRejected
    (obtainedInBreachOfFundamentalRights useWouldTendToDiscreditJustice : Prop) : Prop :=
  obtainedInBreachOfFundamentalRights ∧ useWouldTendToDiscreditJustice

/-- Section 77. Mandatory Québec judicial notice, pleading of unpublished instruments and foreign or other Canadian law discretion. -/
def legalNoticeCompliant
    (source : LegalSource) : Prop :=
  source.compliant

/-- Section 78. Member may notice generally recognized information within specialty. -/
def specialtyFactNoticePermitted
    (generallyRecognizedFactOpinionOrInformation memberSpecialty : Prop) : Prop :=
  generallyRecognizedFactOpinionOrInformation ∧ memberSpecialty

/-- Section 79. Summary of facts and conclusions before evidence. -/
def openingStatementCompliant
    (beforeEvidence factsSummarized conclusionsSoughtStated : Prop) : Prop :=
  beforeEvidence ∧ factsSummarized ∧ conclusionsSoughtStated

/-- Section 80. Credibility safeguards and natural justice for hearsay. -/
def hearsayAdmissible
    (reasonableCredibilitySafeguards naturalJusticeSatisfied : Prop) : Prop :=
  reasonableCredibilitySafeguards ∧ naturalJusticeSatisfied

/-- Section 81. Preponderance represented by greater assessed weight. -/
def preponderanceSatisfied
    (forWeight againstWeight : Nat) : Prop :=
  againstWeight < forWeight

/-- Section 82. Six months unless valid extension. Circumstances and party interests considered before extension or overdue removal. -/
def decisionTimely
    (monthsAfterAdvisement : Nat) (validExtensionMonths : Option Nat) : Prop :=
  monthsAfterAdvisement ≤ validExtensionMonths.getD 6

/-- Section 83. Discretionary withdrawal for incapacity or delay. -/
def chairMayWithdrawMatter
    (onOwnInitiativeOrPartyRequest unableToDecide deadlineMissed : Prop) : Prop :=
  onOwnInitiativeOrPartyRequest ∧ (unableToDecide ∨ deadlineMissed)

/-- Section 84. Continuation route under section 51 or 52. -/
def withdrawnMatterMayContinue
    (withdrawn followsSection51Or52 : Prop) : Prop :=
  withdrawn ∧ followsSection51Or52

/-- Section 85. Signed written termination decision filed as original. -/
def writtenOriginalDecisionCompliant
    (terminatesMatter signed filedWithSecretary : Prop) : Prop :=
  terminatesMatter ∧ signed ∧ filedWithSecretary

/-- Section 86. Record oral decisions in hearing minutes. -/
def oralDecisionRecordCompliant
    (renderedOrallyAtHearing enteredInMinutes : Prop) : Prop :=
  renderedOrallyAtHearing → enteredInMinutes

/-- Section 87. Reopening before decision on determined terms. -/
def inquiryMayReopen
    (takenUnderAdvisement notYetDecided ownInitiativeOrPartyRequest purposesAndConditionsSet : Prop) : Prop :=
  takenUnderAdvisement ∧ notYetDecided ∧ ownInitiativeOrPartyRequest ∧ purposesAndConditionsSet

/-- Section 88. Original in register and true copy filed and supplied on request. -/
def decisionRegisterCompliant
    (originalFiledAndKept trueCopyInCaseFile trueCopiesIssuedOnRequest : Prop) : Prop :=
  originalFiledAndKept ∧ trueCopyInCaseFile ∧ trueCopiesIssuedOnRequest

/-- Section 89. Secretary sends decision to parties, advocates and applicable intervenors. -/
def decisionCopyTransmittalCompliant
    (trueCopyToPartiesAndAdvocates anyIntervenorsReceivedTrueCopy : Prop) : Prop :=
  trueCopyToPartiesAndAdvocates ∧ anyIntervenorsReceivedTrueCopy

/-- Section 90. Signatory correction and immediate notice modeled separately. -/
def clericalCorrectionPermitted
    (writingCalculationOrOtherClericalError originalSignatoriesAct ownInitiativeOrPartyRequest : Prop) : Prop :=
  writingCalculationOrOtherClericalError ∧ originalSignatoriesAct ∧ ownInitiativeOrPartyRequest

/-- Section 91. Commencement on November 25, 2004 and verified historical applicability. -/
def historicalVersionApplies
    (date : Nat) (verifiedOriginalVersionApplicable : Prop) : Prop :=
  20041125 ≤ date ∧ date < 20230331 ∧ verifiedOriginalVersionApplicable

end QuebecLaw.FinancialSector.HistoricalBureauEvidenceAndDecisions
