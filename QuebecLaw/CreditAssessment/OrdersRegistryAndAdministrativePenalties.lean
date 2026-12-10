namespace QuebecLaw.CreditAssessment.OrdersRegistryAndAdministrativePenalties

/-- Section 55. Models the covered parties, notice and protection against overlapping Commission proceedings. -/
def ordinaryOrderMayIssue
    (agentOrThirdPartyActingForAgent authorityFindsStatutoryNonperformance priorNoticeComplies
    agentNoticeGivenIfThirdParty disagreementBeforeOrDecidedByCommission : Prop)
    (priorNoticeDays : Nat) : Prop :=
  agentOrThirdPartyActingForAgent ∧ authorityFindsStatutoryNonperformance ∧ priorNoticeComplies
    ∧ agentNoticeGivenIfThirdParty ∧ 15 ≤ priorNoticeDays ∧ ¬
    disagreementBeforeOrDecidedByCommission

/-- Section 56. Models reasons, service and the later specified-date requirement when applicable. -/
def orderTakesEffect
    (reasonsGiven servedOnAllApplicablePersons laterDateSpecified laterSpecifiedDateReached : Prop) :
    Prop :=
  reasonsGiven ∧ servedOnAllApplicablePersons ∧ (laterDateSpecified → laterSpecifiedDateReached)

/-- Section 57. Models the exception to prior notice, reasons, service and duration. -/
def provisionalOrderQualifies
    (authorityBelievesDelayMayBeDetrimental givesReasons servedOnPerson : Prop) (validityDays :
    Nat) : Prop :=
  authorityBelievesDelayMayBeDetrimental ∧ givesReasons ∧ servedOnPerson ∧ validityDays ≤ 15

/-- Section 57. The person concerned may submit observations within six days after receipt. -/
def provisionalOrderObservationsTimely (daysAfterReceipt : Nat) : Prop :=
  daysAfterReceipt ≤ 6

/-- Section 58. Models authority over orders it issued under the Act. -/
def authorityMayRevokeOrAmendOrder
    (authorityIssuedOrderUnderAct : Prop) : Prop :=
  authorityIssuedOrderUnderAct

/-- Section 59. Models the forum and subject matter of an injunction. -/
def authorityMaySeekInjunction
    (matterRelatesToCarryingOutAct appliesToSuperiorCourtJudge : Prop) : Prop :=
  matterRelatesToCarryingOutAct ∧ appliesToSuperiorCourtJudge

/-- Section 60. Models initiative and relation to the Act. -/
def authorityMayInterveneWithoutNotice
    (itsOwnInitiative proceedingRelatesToActProvision : Prop) : Prop :=
  itsOwnInitiative ∧ proceedingRelatesToActProvision

/-- Section 61. Models statutory contents of an agent's entry. -/
def agentRegisterEntryComplies
    (legalName alternateQuebecNameWhenDifferent headOfficeAddress
    principalQuebecEstablishmentWhenRequired otherUsefulInfo : Prop) : Prop :=
  legalName ∧ alternateQuebecNameWhenDifferent ∧ headOfficeAddress ∧
    principalQuebecEstablishmentWhenRequired ∧ otherUsefulInfo

/-- Section 62. Models trigger and document-based exception. -/
def registryChangeDeclarationRequired
    (registryInfoMustChange authorityAlreadyInformedByActDocument : Prop) : Prop :=
  registryInfoMustChange ∧ ¬ authorityAlreadyInformedByActDocument

/-- Section 62. Time runs from the event giving rise to the change. -/
def registryChangeDeclarationTimely (daysAfterChange : Nat) : Prop :=
  daysAfterChange ≤ 30

/-- Section 63. Models authority and maximum period for administrative cost determinations. -/
def costAssessmentPeriodValid
    (determinedByGovernment : Prop) (periodYears : Nat) : Prop :=
  determinedByGovernment ∧ periodYears ≤ 3

/-- Section 66. Models the additional regulation-making power. -/
def authorityMaySetAgentPracticeStandards
    (regulation commercialOrManagementPractice : Prop) : Prop :=
  regulation ∧ commercialOrManagementPractice

/-- Section 67. Models notice and the waiting period before submission or making. -/
def regulationAdoptionTimingComplies
    (draftInBulletin withNoticeUnderRegulationsAct10 : Prop) (daysSincePublication : Nat) : Prop
    :=
  draftInBulletin ∧ withNoticeUnderRegulationsAct10 ∧ 30 ≤ daysSincePublication

/-- Section 67. The Gazette publication controls the commencement date. -/
def regulationEffectDate (gazetteDate : Nat) (laterDate : Option Nat) : Nat :=
  max gazetteDate (laterDate.getD gazetteDate)

/-- Section 67. Use the Gazette text when the two publications differ. -/
def operativeRegulationText (gazetteText : String) : String :=
  gazetteText

/-- Section 68. Models the price-limit power, including a zero price. -/
def governmentMaySetServicePriceLimit
    (governmentRegulation serviceToPersonConcernedByHeldRecord : Prop) : Prop :=
  governmentRegulation ∧ serviceToPersonConcernedByHeldRecord

/-- Section 69. Models the grounds for the $1,000 penalty. -/
def mayImposeSection69Penalty
    (creditAssessmentAgent complaintsReportMissingIncompleteOrLate
    annualAffairsStatementMissingIncompleteOrLate : Prop) : Prop :=
  creditAssessmentAgent ∧ (complaintsReportMissingIncompleteOrLate ∨
    annualAffairsStatementMissingIncompleteOrLate)

/-- Section 70. Models the grounds for the $2,500 penalty. -/
def mayImposeSection70Penalty
    (creditAssessmentAgent requiredComplaintsPolicyMissing requiredRegisterNotKept : Prop) :
    Prop :=
  creditAssessmentAgent ∧ (requiredComplaintsPolicyMissing ∨ requiredRegisterNotKept)

/-- Section 71. Models six grounds for the $5,000 penalty. -/
def mayImposeSection71Penalty
    (creditAssessmentAgent prohibitedFeeDemand prohibitedUseOfRightsExercise noWrittenReply
    noFollowUpOrRatingExplanation noRegisterEntryNotice noFreeOnlineAccess : Prop) : Prop :=
  creditAssessmentAgent ∧ (prohibitedFeeDemand ∨ prohibitedUseOfRightsExercise ∨ noWrittenReply
    ∨ noFollowUpOrRatingExplanation ∨ noRegisterEntryNotice ∨ noFreeOnlineAccess)

/-- Section 72. Models differential penalty for an order or other decision. -/
def orderNoncompliancePenaltyMatches
    (naturalPerson : Bool) (noncomplianceWithAuthorityOrderOrDecision : Prop) (amount : Nat) :
    Prop :=
  noncomplianceWithAuthorityOrderOrDecision ∧ amount = (if naturalPerson then 2000 else 10000)

end QuebecLaw.CreditAssessment.OrdersRegistryAndAdministrativePenalties
