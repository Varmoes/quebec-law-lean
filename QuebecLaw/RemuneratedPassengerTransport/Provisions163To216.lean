namespace QuebecLaw.RemuneratedPassengerTransport.Provisions163To216

/-- T-11.2, s. 160. -/
def firstCommissionTargetsStartDate (dateYYYYMMDD : Nat) : Prop :=
  dateYYYYMMDD = 20221010

/-- T-11.2, s. 161. -/
def annualTargetReportingScope (authorizedSystemOperator registeredDispatcher : Prop) : Prop :=
  authorizedSystemOperator ∨ registeredDispatcher

/-- T-11.2, s. 162. -/
def annualTargetPenaltyGate
    (operatorOrDispatcher failedApplicableTargetForYear : Prop) (perMissingAutomobileDollars : Nat) : Prop :=
  operatorOrDispatcher ∧
    failedApplicableTargetForYear ∧ 500 < perMissingAutomobileDollars ∧ perMissingAutomobileDollars ≤ 5000

/-- T-11.2, s. 163. -/
def targetPenaltyCreditToClimateFund (penaltyImposedByCommissionUnderTargetDivision : Prop) : Prop :=
  penaltyImposedByCommissionUnderTargetDivision

/-- T-11.2, s. 164. -/
def nationalPanelEstablishedForRemuneratedAutomobileTransport
    (quebecWideAdvisoryPanel remuneratedPassengerTransportationByAutomobile : Prop) : Prop :=
  quebecWideAdvisoryPanel ∧ remuneratedPassengerTransportationByAutomobile

/-- T-11.2, s. 165. -/
def panelCompositionSizeGate
    (presidentGovernmentAppointed otherMembersMinisterAppointed : Prop) (otherMembers : Nat) : Prop :=
  presidentGovernmentAppointed ∧ otherMembersMinisterAppointed ∧ otherMembers ≤ 9

/-- T-11.2, s. 166. -/
def qualificationExceptionScope (coveredByListedTransportException : Prop) : Prop :=
  coveredByListedTransportException

/-- T-11.2, s. 167. -/
def inspectorPowersExtendToCoveredExceptionProvider
    (authorizedInspector coveredOrganizationOrProvider : Prop) : Prop :=
  authorizedInspector ∧ coveredOrganizationOrProvider

/-- T-11.2, s. 168. -/
def exceptInspectorRuleActExcluded (transportWithinListedExemptionCase : Prop) : Prop :=
  transportWithinListedExemptionCase

/-- T-11.2, s. 169. -/
def section169BaseFineRange (naturalPerson : Bool) (fine : Nat) : Prop :=
  if naturalPerson then 250 ≤ fine ∧ fine ≤ 750 else 500 ≤ fine ∧ fine ≤ 1500

/-- T-11.2, s. 170. -/
def section170BaseFineRange (naturalPerson : Bool) (fine : Nat) : Prop :=
  if naturalPerson then 500 ≤ fine ∧ fine ≤ 1500 else 1000 ≤ fine ∧ fine ≤ 3000

/-- T-11.2, s. 171. -/
def section171BaseFineRange (naturalPerson : Bool) (fine : Nat) : Prop :=
  if naturalPerson then 1000 ≤ fine ∧ fine ≤ 5000 else 2000 ≤ fine ∧ fine ≤ 10000

/-- T-11.2, s. 172. -/
def section172BaseFineRange (naturalPerson : Bool) (fine : Nat) : Prop :=
  if naturalPerson then 2500 ≤ fine ∧ fine ≤ 25000 else 5000 ≤ fine ∧ fine ≤ 50000

/-- T-11.2, s. 173. -/
def section173BaseFineRange (naturalPerson : Bool) (fine : Nat) : Prop :=
  if naturalPerson then 5000 ≤ fine ∧ fine ≤ 50000 else 10000 ≤ fine ∧ fine ≤ 100000

/-- T-11.2, s. 174. -/
def regulatoryFineCeiling (naturalPerson : Bool) (maximumFine : Nat) : Prop :=
  maximumFine ≤ (if naturalPerson then 50000 else 100000)

/-- T-11.2, s. 175. -/
def repeatOffenceFineMultiplier (qualifyingPriorOffence priorPenaltyForRepeatOffence : Bool) : Nat :=
  if qualifyingPriorOffence then (if priorPenaltyForRepeatOffence then 3 else 2) else 1

/-- T-11.2, s. 176. -/
def directorOrOfficerFineBound (naturalPersonBound : Nat) : Nat :=
  2 * naturalPersonBound

/-- T-11.2, s. 177. -/
def continuingOffenceCount (daysOfContinuance : Nat) : Nat :=
  daysOfContinuance

/-- T-11.2, s. 178. -/
def partyToSameOffencePenalty (helpedOrInducedCommissionOfOffence : Prop) : Prop :=
  helpedOrInducedCommissionOfOffence

/-- T-11.2, s. 179. -/
def remuneratedTransportationPrimaFacieEvidence
    (offeredToPublic providedByQualifiedDriver : Prop) (contraryEvidence : Bool) : Prop :=
  (offeredToPublic ∨ providedByQualifiedDriver) ∧ contraryEvidence = false

/-- T-11.2, s. 180. -/
def directorOffencePresumption
    (offenceByEntityOrQualifyingRepresentative personIsDirector : Prop) (dueDiligenceEstablished : Bool) : Prop :=
  offenceByEntityOrQualifyingRepresentative ∧ personIsDirector ∧ dueDiligenceEstablished = false

/-- T-11.2, s. 181. -/
def judgeReasonsRequiredForMinimumFine (aggravatingFactorPresent minimumFineChosen : Prop) : Prop :=
  aggravatingFactorPresent ∧ minimumFineChosen

/-- T-11.2, s. 182. -/
def financialBenefitAdditionalFineGate
    (prosecutorApplicationSubmittedWithStatement : Prop) (extraFine benefit : Nat) : Prop :=
  prosecutorApplicationSubmittedWithStatement ∧ extraFine ≤ benefit

/-- T-11.2, s. 183. -/
def inabilityToPayMayBeConsidered
    (fixingFineAboveStatutoryMinimum fixingTimeToPay proofOfAssetsAndLiabilities : Prop) : Prop :=
  (fixingFineAboveStatutoryMinimum ∨ fixingTimeToPay) ∧ proofOfAssetsAndLiabilities

/-- T-11.2, s. 184. -/
def penalProceedingsPrescriptionDeadline
    (threeYearsFromOffence twoYearsFromDiscoveringInquiryStart : Nat) : Nat :=
  max threeYearsFromOffence twoYearsFromDiscoveringInquiryStart

/-- T-11.2, s. 185. -/
def penalProcedureRecoveryScope (qualifiedDebtorOwesCoveredAmount : Prop) : Prop :=
  qualifiedDebtorOwesCoveredAmount

/-- T-11.2, s. 186. -/
def operatorAdministrativePenaltyAmount (qualifyingOperatorFailure : Prop) (dollars : Nat) : Prop :=
  qualifyingOperatorFailure ∧ dollars = 450

/-- T-11.2, s. 187. -/
def continuingAdministrativeFailuresCount (daysOfContinuance : Nat) : Nat :=
  daysOfContinuance

/-- T-11.2, s. 188. -/
def regulatoryAdministrativePenaltyDesignationGate
    (governmentRegulationSpecifiesFailure : Prop) : Prop :=
  governmentRegulationSpecifiesFailure

/-- T-11.2, s. 189. -/
def nonComplianceNoticeMayIssue (subdivisionOneFailure : Prop) : Prop :=
  subdivisionOneFailure

/-- T-11.2, s. 190. -/
def administrativePenaltyPrescriptionWindow (withinTwoYearsFromFailure : Prop) : Prop :=
  withinTwoYearsFromFailure

/-- T-11.2, s. 191. -/
def administrativePenaltyBarredAfterSameStatementOfOffence
    (statementAlreadyServed sameProvision sameDay sameFacts : Prop) : Prop :=
  statementAlreadyServed ∧ sameProvision ∧ sameDay ∧ sameFacts

/-- T-11.2, s. 192. -/
def administrativePenaltyImpositionByNotice (noticeOfClaimNotified : Prop) : Prop :=
  noticeOfClaimNotified

/-- T-11.2, s. 193. -/
def administrativePenaltyReviewApplicationTimely
    (writtenApplicationToCommission : Prop) (daysAfterNotification : Nat) : Prop :=
  writtenApplicationToCommission ∧ daysAfterNotification ≤ 30

/-- T-11.2, s. 194. -/
def reviewOpportunityGate (opportunityForObservations opportunityToCompleteRecord : Prop) : Prop :=
  opportunityForObservations ∧ opportunityToCompleteRecord

/-- T-11.2, s. 195. -/
def reviewDecisionFormGate
    (writtenClearlyAndConcisely reasons notification statesContestRight : Prop) : Prop :=
  writtenClearlyAndConcisely ∧ reasons ∧ notification ∧ statesContestRight

/-- T-11.2, s. 196. -/
def confirmedPenaltyContestTimely
    (decisionConfirmsPenalty : Prop) (daysAfterNotification : Nat) : Prop :=
  decisionConfirmsPenalty ∧ daysAfterNotification ≤ 30

/-- T-11.2, s. 197. -/
def directorOrOfficerSolidaryLiability
    (responsiblePartyDefaulted personIsDirectorOrOfficer : Prop) (dueCareAndDiligenceEstablished : Bool) : Prop :=
  responsiblePartyDefaulted ∧ personIsDirectorOrOfficer ∧ dueCareAndDiligenceEstablished = false

/-- T-11.2, s. 198. -/
def legalHypothecSecurityScope
    (propertyOfResponsibleParty propertyOfSolidarilyLiableDirectorOrOfficer : Prop) : Prop :=
  propertyOfResponsibleParty ∨ propertyOfSolidarilyLiableDirectorOrOfficer

/-- T-11.2, s. 199. -/
def commissionMustKeepPenaltyRegister (penaltyImposedByCommission : Prop) : Prop :=
  penaltyImposedByCommission

/-- T-11.2, s. 200. -/
def ordinaryDebtClaimNoticeScope
    (amountOwingUnderAct : Prop) (insuranceContributionOrSaaqFeeOrAdministrativePenalty : Bool) : Prop :=
  amountOwingUnderAct ∧ insuranceContributionOrSaaqFeeOrAdministrativePenalty = false

/-- T-11.2, s. 201. -/
def ordinaryClaimContestTimely
    (noticeOtherThanPenaltyClaim : Prop) (daysAfterNotification : Nat) : Prop :=
  noticeOtherThanPenaltyClaim ∧ daysAfterNotification ≤ 30

/-- T-11.2, s. 202. -/
def paymentAgreementMayIncludePenalty (saaqOrCommissionItsOwnDebtor : Prop) : Prop :=
  saaqOrCommissionItsOwnDebtor

/-- T-11.2, s. 203. -/
def ordinaryRecoveryCertificateIssuanceGate
    (outstandingAmountOrPaymentAgreementBreach relevantContestOrReviewPeriodExpired : Prop) : Prop :=
  outstandingAmountOrPaymentAgreementBreach ∧ relevantContestOrReviewPeriodExpired

/-- T-11.2, s. 204. -/
def taxRefundMayBeWithheld
    (recoveryCertificateIssued sectionThirtyOneTaxAdministrationConditions : Prop) : Prop :=
  recoveryCertificateIssued ∧ sectionThirtyOneTaxAdministrationConditions

/-- T-11.2, s. 205. -/
def recoveryDecisionEnforceableAsFinalJudgment
    (certificateAndReproductionFiledInCompetentCourt finalDecisionStatesDebtAmount : Prop) : Prop :=
  certificateAndReproductionFiledInCompetentCourt ∧ finalDecisionStatesDebtAmount

/-- T-11.2, s. 206. -/
def recoveryChargeDue (chargeCaseAndConditionsPrescribedByGovernmentRegulation : Prop) : Prop :=
  chargeCaseAndConditionsPrescribedByGovernmentRegulation

/-- T-11.2, s. 207. -/
def recoveryDebtorDefinition
    (personRequiredToPayActAmount liableResponsibleParty solidarilyLiableDirectorOrOfficer : Prop) : Prop :=
  personRequiredToPayActAmount ∨ liableResponsibleParty ∨ solidarilyLiableDirectorOrOfficer

/-- T-11.2, s. 208. -/
def individualDecisionContestDeadline (daysAfterNotification : Nat) : Prop :=
  daysAfterNotification ≤ 30

/-- T-11.2, s. 209. -/
def ordinaryIndividualDecisionNotificationDuty
    (individualDecision : Prop) (decisionUnderSection196OrNoticeUnderSection201 : Bool) : Prop :=
  individualDecision ∧ decisionUnderSection196OrNoticeUnderSection201 = false

/-- T-11.2, s. 210. -/
def contestStaysExecution
    (section196Decision tribunalOrdersStayForUrgencyOrSeriousIrreparableInjury : Prop) : Prop :=
  section196Decision ∨ tribunalOrdersStayForUrgencyOrSeriousIrreparableInjury

/-- T-11.2, s. 211. -/
def tribunalCannotSubstitutePublicInterestAssessment
    (commissionDecisionUnderAct tribunalWouldSubstitutePublicInterestAssessment : Prop) : Prop :=
  commissionDecisionUnderAct ∧ tribunalWouldSubstitutePublicInterestAssessment

/-- T-11.2, s. 212. -/
def governmentDelegationGate
    (eligibleBody powerWithinListedProvisions : Prop) (regulationMakingPower : Bool) : Prop :=
  eligibleBody ∧ powerWithinListedProvisions ∧ regulationMakingPower = false

/-- T-11.2, s. 213. -/
def supplementaryPowersAgreementCommencementGate (governmentApproved : Prop) : Prop :=
  governmentApproved

end QuebecLaw.RemuneratedPassengerTransport.Provisions163To216
