namespace QuebecLaw.Railways.Provisions031To060

inductive RegulationSubject
  | minimumLiabilityInsurance
  | solvencyProofAndMinimum
  | competenceApplicationDocuments
  | tariffConditionsForShipperRequest
  | competenceAndMediationFees
  deriving DecidableEq

def authorizedRegulationSubjects : List RegulationSubject :=
  [.minimumLiabilityInsurance, .solvencyProofAndMinimum, .competenceApplicationDocuments,
    .tariffConditionsForShipperRequest, .competenceAndMediationFees]

/-- Section 31. Interim decisions before award at arbitrator’s discretion. -/
def interimDecisionAvailable
    (beforeFinalAward arbitratorConsidersJustAndExpedient : Prop) : Prop :=
  beforeFinalAward ∧ arbitratorConsidersJustAndExpedient

/-- Section 32. Rail safety and fair commercial value factors for compensation awards. -/
def compensationAwardFactorsConsidered
    (railSafetyConsidered fairCommercialValueOfServicesConsidered fairCommercialValueOfFacilitiesWithPrivateInvestmentConsidered : Prop) : Prop :=
  railSafetyConsidered ∧ fairCommercialValueOfServicesConsidered ∧ fairCommercialValueOfFacilitiesWithPrivateInvestmentConsidered

/-- Section 33. Written, reasoned award. -/
def awardFormComplies
    (written givesReasons : Prop) : Prop :=
  written ∧ givesReasons

/-- Section 34. Original to Commission and copies to parties simultaneously. -/
def awardDeliveryComplies
    (originalSentToCommission copiesSentSimultaneouslyToEveryParty : Prop) : Prop :=
  originalSentToCommission ∧ copiesSentSimultaneouslyToEveryParty

/-- Section 35. Award binds for one to two years. -/
def awardBindingTermComplies
    (atLeastOneCalendarYear atMostTwoCalendarYears : Prop) : Prop :=
  atLeastOneCalendarYear ∧ atMostTwoCalendarYears

/-- Section 36. Award enforceable through competent court on suit by either party. -/
def awardMayBeExecutedByCourt
    (eitherPartyInstitutedSuit courtHasJurisdiction : Prop) : Prop :=
  eitherPartyInstitutedSuit ∧ courtHasJurisdiction

/-- Section 37. Equal sharing regardless of abandonment. -/
def proceedingCostsSharedEqually
    (eachPartyPaysEqualShare : Prop) : Prop :=
  eachPartyPaysEqualShare

/-- Section 38. All five statutory subject categories for Government regulation. -/
def subjectEligibleForRegulation
    (subject : RegulationSubject) : Prop :=
  subject ∈ authorizedRegulationSubjects

/-- Section 39. Inclusive $1,000–$6,000 fine where a listed offence is established. -/
def statutoryFineInRange
    (coveredOffenceEstablished : Prop) (dollars : Nat) : Prop :=
  coveredOffenceEstablished ∧ 1000 ≤ dollars ∧ dollars ≤ 6000

/-- Section 54. Consistent Transport Act rules apply with necessary adaptations. -/
def adaptedTransportRuleApplies
    (matterBeforeCommissionUnderRailwayAct coveredTransportRule consistentWithRailwayAct : Prop) : Prop :=
  matterBeforeCommissionUnderRailwayAct ∧ coveredTransportRule ∧ consistentWithRailwayAct

/-- Section 55. Statutory authority cross-references jurisdiction and former federal railway connection provision. -/
def commissionMayRequireRailwayConnection
    (connectedRailwaySubjectToNamedFederalAct compliesWithSection151 : Prop) : Prop :=
  connectedRailwaySubjectToNamedFederalAct ∧ compliesWithSection151

/-- Section 56. Historical Companies Act continuance regime applies from December 17, 1993. -/
def historicalContinuanceRegimeApplies
    (railwayCompanyWithShareCapitalConstitutedByAct : Prop) (date : Nat) : Prop :=
  railwayCompanyWithShareCapitalConstitutedByAct ∧ 19931217 ≤ date

/-- Section 57. Timely general application from qualifying companies. -/
def generalContinuingCompanyApplicationTimely
    (companyInSection56FirstParagraph filedApplicationWithinThreeCalendarMonthsOfContinuanceDate : Prop) : Prop :=
  companyInSection56FirstParagraph ∧ filedApplicationWithinThreeCalendarMonthsOfContinuanceDate

/-- Section 58. Section 7 obligation applies from July 1, 1994 to specified companies. -/
def competenceObligationAppliesToTransitionCompany
    (companyCoveredBySection56Or57 : Prop) (date : Nat) : Prop :=
  companyCoveredBySection56Or57 ∧ 19940701 ≤ date

/-- Section 59. Minister of Transport responsibility. -/
def transportMinisterResponsible
    (actorIsMinisterOfTransport : Prop) : Prop :=
  actorIsMinisterOfTransport

end QuebecLaw.Railways.Provisions031To060
