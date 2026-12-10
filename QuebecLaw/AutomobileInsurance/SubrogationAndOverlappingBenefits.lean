namespace QuebecLaw.AutomobileInsurance.SubrogationAndOverlappingBenefits

def decisionExecutable (eligibleDecision certificateFiledInCompetentCourt : Bool) : Bool :=
  eligibleDecision && certificateFiledInCompetentCourt

/-- Section 83.57. The second branch remains subject to sections 83.63 and 83.64. -/
def bodilyInjuryActionBarred (compensationRegimeApplies automobileCausedInjury
    coveredOtherStatutoryBenefits subjectToException : Bool) : Bool :=
  compensationRegimeApplies ||
    (automobileCausedInjury && coveredOtherStatutoryBenefits && !subjectToException)

def privateInsuranceClaimPreserved (claimUnderPrivateInsurance : Bool) : Bool :=
  claimUnderPrivateInsurance

def foreignExcessRemedyPreserved (entitledUnderTitle outsideQuebec excessRemedyUnderLocalLaw :
    Bool) : Bool :=
  entitledUnderTitle && outsideQuebec && excessRemedyUnderLocalLaw

def societeReleasedForObstruction (foreignRemedyExercised remedyPrevented societeAuthorized :
    Bool) : Bool :=
  foreignRemedyExercised && remedyPrevented && !societeAuthorized

structure SubrogationFacts where
  decisionToCompensate : Bool
  responsibleNonresident : Bool
  liableForNonresidentInjury : Bool

/-- Section 83.60 uses responsibility under the law applicable where the accident occurred. -/
def foreignSubrogation (outsideQuebec : Bool) (facts : SubrogationFacts) : Bool :=
  outsideQuebec && facts.decisionToCompensate &&
    (facts.responsibleNonresident || facts.liableForNonresidentInjury)

/-- Section 83.61 adds a court determination and prescription from the compensation decision. -/
def quebecSubrogationEnforceable (insideQuebec courtDetermined withinThreeYears : Bool)
    (facts : SubrogationFacts) : Bool :=
  insideQuebec && facts.decisionToCompensate && courtDetermined && withinThreeYears &&
    (facts.responsibleNonresident || facts.liableForNonresidentInjury)

inductive SubrogatedBody
  | labourCommission | employer | justiceMinister | healthInsuranceBoard | government

def parallelSubrogationRemedy (_body : SubrogatedBody) (subrogatedUnderListedAct
    responsibleNonresident liableForNonresidentInjury : Bool) : Bool :=
  subrogatedUnderListedAct && (responsibleNonresident || liableForNonresidentInjury)

def industrialBenefitsMustBeClaimed (entitledUnderAutoAct entitledUnderIndustrialAct : Bool) :
    Bool :=
  entitledUnderAutoAct && entitledUnderIndustrialAct

def mayElectCompensation (entitledUnderAutoAct entitledUnderListedAssistanceAct : Bool) : Bool :=
  entitledUnderAutoAct && entitledUnderListedAssistanceAct

def electedAssistanceDisplacesAutoRight (compensationUnderListedAssistanceAct : Bool) : Bool :=
  compensationUnderListedAssistanceAct

def overlapProhibited (receivingAutoIncomeReplacement newEvent coveredNewClaim : Bool) : Bool :=
  receivingAutoIncomeReplacement && newEvent && coveredNewClaim

def interimAutoPaymentsContinue (receivingAutoIncomeReplacement newEvent coveredNewClaim
    allEntitlementsAndAmountsDetermined : Bool) : Bool :=
  overlapProhibited receivingAutoIncomeReplacement newEvent coveredNewClaim &&
    !allEntitlementsAndAmountsDetermined

inductive CoordinationPlan
  | industrialAccident | goodCitizenship | crimeVictim

inductive AgreementCounterparty
  | labourCommission | justiceMinister
  deriving DecidableEq

def agreementCounterparty : CoordinationPlan → AgreementCounterparty
  | .industrialAccident => .labourCommission
  | .goodCitizenship | .crimeVictim => .justiceMinister

def coordinationAgreementCoversRequiredMatters (distinguishesDamage determinesEntitlementsAndAmounts
    allocatesPaymentAndReimbursement : Bool) : Bool :=
  distinguishesDamage && determinesEntitlementsAndAmounts && allocatesPaymentAndReimbursement

/-- Sections 83.67 and 83.67.1 use the respective counterparty and an exclusive contestation. -/
def jointDecisionRequired (coveredNewClaim underCoordinationAgreement : Bool) : Bool :=
  coveredNewClaim && underCoordinationAgreement

inductive ContestAct
  | automobile | industrialAccident | goodCitizenship | crimeVictim

def mayContestJointDecision (plan : CoordinationPlan) (act : ContestAct)
    (aggrieved alreadyContested : Bool) : Bool :=
  aggrieved && !alreadyContested && match plan, act with
    | _, .automobile => true
    | .industrialAccident, .industrialAccident => true
    | .goodCitizenship, .goodCitizenship | .goodCitizenship, .crimeVictim
    | .crimeVictim, .goodCitizenship | .crimeVictim, .crimeVictim => true
    | _, _ => false

end QuebecLaw.AutomobileInsurance.SubrogationAndOverlappingBenefits
