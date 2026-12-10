namespace QuebecLaw.GovernmentEmployeesRetirement.Provisions421To525

/-- Applicable version, plan, and transitional rules must be independently verified. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- R-10, s. 158.0.2. Larger of accrued contributions with interest and actuarial value on transfer date. -/
def judgePensionTransferAmount (contributionsWithInterest actuarialPensionValue : Nat) : Nat :=
  max contributionsWithInterest actuarialPensionValue

/-- R-10, s. 163. Pension committee established for four named plans. -/
def pensionCommitteePlanCoverage (chapter : String) : Prop :=
  chapter ∈ ["R-10", "R-11", "R-12", "R-9.1"]

/-- R-10, s. 164. Government-appointed chair plus 24 members, with maximum two-year term. -/
def pensionCommitteeAppointmentCount (governmentAppoints : Prop) (otherMembers termYears : Nat) : Prop :=
  governmentAppoints ∧ otherMembers = 24 ∧ termYears ≤ 2

/-- R-10, s. 165. Committee reexamines listed plan decisions on request. -/
def pensionCommitteeReviewFunction (requestMade decisionOfRetraiteQuebec fallsUnderListedPlan : Prop) : Prop :=
  requestMade ∧ decisionOfRetraiteQuebec ∧ fallsUnderListedPlan

/-- R-10, s. 165.1. Committee may ask Retraite Québec for administrative study. -/
def committeeMayRequestStudy (subjectIsAdministrationOfSection165ListedPlan : Prop) : Prop :=
  subjectIsAdministrationOfSection165ListedPlan

/-- R-10, s. 165.2. Committee may recommend on application of listed plans to competent recipients. -/
def committeeMayRecommend (concernsListedPlanApplication addressedToStatutoryRecipient : Prop) : Prop :=
  concernsListedPlanApplication ∧ addressedToStatutoryRecipient

/-- R-10, s. 166. Member stays until replacement or reappointment. -/
def committeeMemberHoldover (termExpired replacedOrReappointed : Prop) : Prop :=
  termExpired ∧ ¬ replacedOrReappointed

/-- R-10, s. 166.1. R-12.1 §196.2 chair temporarily substitutes. -/
def temporaryCommitteeChairSubstitution (chairAbsentOrUnable substituteChairsR12_1Committee : Prop) : Prop :=
  chairAbsentOrUnable ∧ substituteChairsR12_1Committee

/-- R-10, s. 167. Non-chair member's attendance allowance and justifiable costs under standards. -/
def committeeNonChairCompensationGate (nonChair allowableAttendanceOrJustifiableCosts : Prop) : Prop :=
  nonChair ∧ allowableAttendanceOrJustifiableCosts

/-- R-10, s. 168. Quorum includes chair and at least seven representatives from each side. -/
def pensionCommitteeQuorum (chairPresent : Prop) (employeeAndBeneficiaryReps governmentReps : Nat) : Prop :=
  chairPresent ∧ 7 ≤ employeeAndBeneficiaryReps ∧ 7 ≤ governmentReps

/-- R-10, s. 169. Chair can vote only in tie on non-excluded resolutions. -/
def pensionCommitteeChairVote (tiedVote subjectInEnumeratedExclusions : Prop) : Prop :=
  tiedVote ∧ ¬ subjectInEnumeratedExclusions

/-- R-10, s. 170. Designate eligible employee other than Retraite Québec secretary. -/
def committeeSecretaryDesignation (designatedByRetraiteQuebec employeeOfRetraiteQuebec secretaryOfRetraiteQuebec : Prop) : Prop :=
  designatedByRetraiteQuebec ∧ employeeOfRetraiteQuebec ∧ ¬ secretaryOfRetraiteQuebec

/-- R-10, s. 171. Government approval before internal by-law takes effect. -/
def committeeBylawInForce (governmentApproved committeeBylawOnPowersOrManagement : Prop) : Prop :=
  governmentApproved ∧ committeeBylawOnPowersOrManagement

/-- R-10, s. 172. Certified and approved minutes are authentic. -/
def approvedMinutesAuthentic (approvedByCommittee certifiedByAuthorizedSigner : Prop) : Prop :=
  approvedByCommittee ∧ certifiedByAuthorizedSigner

/-- R-10, s. 173. Ordinary composition and scope of delegable powers. -/
def ordinarySubcommitteeDelegation (delegatedPowerWithin165Paragraph1_3Or3_1 : Prop) (governmentReps employeeAndBeneficiaryReps : Nat) : Prop :=
  delegatedPowerWithin165Paragraph1_3Or3_1 ∧ governmentReps = 2 ∧ employeeAndBeneficiaryReps = 2

/-- R-10, s. 173.0.1. Retraite Québec president, vice-presidents and employees cannot be committee members. -/
def retirementAgencyOfficerCannotServe (retirementAgencyPresidentVicePresidentOrEmployee : Prop) : Prop :=
  retirementAgencyPresidentVicePresidentOrEmployee

/-- R-10, s. 173.0.2. Good-faith official act or omission protected from proceedings. -/
def pensionCommitteeGoodFaithProtection (committeeSubcommitteeOrMember officialActOrOmission goodFaith : Prop) : Prop :=
  committeeSubcommitteeOrMember ∧ officialActOrOmission ∧ goodFaith

/-- R-10, s. 174. Retraite Québec fallback valuation after more than three years. -/
def valuationFallbackDuty (committeeDidNotRequestAfterCycle : Prop) (yearsSinceLastValuation : Nat) : Prop :=
  committeeDidNotRequestAfterCycle ∧ 3 < yearsSinceLastValuation

/-- R-10, s. 175. Retraite Québec bears consulting actuary costs. -/
def consultingActuaryCosts (feesOrExpensesOfConsultingActuary : Prop) : Prop :=
  feesOrExpensesOfConsultingActuary

/-- R-10, s. 176. Equal employee/employer cost share for R-10 plan after transition date. -/
def planEqualCostSharing (applicableFromJuly1_1982 : Prop) (employeeShare employerShare : Nat) : Prop :=
  applicableFromJuly1_1982 ∧ employeeShare = employerShare

/-- R-10, s. 177. Rate set by regulation and based on actuarial valuation with prescribed January adjustments. -/
def contributionRateAdjustmentBasis (regulationSetsRate basedOnActuarialValuation applicableJanuary1Adjustment : Prop) : Prop :=
  regulationSetsRate ∧ basedOnActuarialValuation ∧ applicableJanuary1Adjustment

/-- R-10, s. 178. Actuarial estimates report needed for bill that would amend plan. -/
def pensionAmendmentBillReportRequired (billIntroduced wouldAmendGovernmentEmployeePlan : Prop) : Prop :=
  billIntroduced ∧ wouldAmendGovernmentEmployeePlan

/-- R-10, s. 179. Ordinary one-year window after sending covered decision. -/
def ordinaryReexaminationWindow (employeeOrBeneficiary coveredDecision : Prop) (elapsedYears : Nat) : Prop :=
  employeeOrBeneficiary ∧ coveredDecision ∧ elapsedYears ≤ 1

/-- R-10, s. 180. Tie preserves decision and sends request to arbitrator. -/
def tiesSentToArbitrator (noCommitteeDecisionBecauseTied : Prop) : Prop :=
  noCommitteeDecisionBecauseTied

/-- R-10, s. 181. Apply for arbitration within 90 days after committee decision sent. -/
def arbitrationApplicationDeadline (daysSinceCommitteeDecisionSent : Nat) : Prop :=
  daysSinceCommitteeDecisionSent ≤ 90

/-- R-10, s. 182. Employee or beneficiary may be represented by their association or union. -/
def pensionReviewRepresentative (employeeOrBeneficiary representedByOwnAssociationOrUnion : Prop) : Prop :=
  employeeOrBeneficiary ∧ representedByOwnAssociationOrUnion

/-- R-10, s. 183. Ordinary appointments of three arbitrators after consultation for up to two years. -/
def ordinaryArbitratorAppointment (governmentAppointment committeeConsulted : Prop) (arbitrators years : Nat) : Prop :=
  governmentAppointment ∧ committeeConsulted ∧ arbitrators = 3 ∧ years ≤ 2

/-- R-10, s. 184. Written reasons within 90 days after hearing absent agreed extension. -/
def pensionArbitrationDecisionTiming (writtenDecisionAndReasons agreedExtensionApplies : Prop) (daysSinceHearing : Nat) : Prop :=
  writtenDecisionAndReasons ∧ (daysSinceHearing ≤ 90 ∨ agreedExtensionApplies)

/-- R-10, s. 184.1. Identifies procedural cross-references to C-27 and C-25.01. -/
def pensionArbitrationProcedureReferences (isLabourCodeSection : Bool) (label : String) : Prop :=
  if isLabourCodeSection then label ∈ ["100.6", "100.7", "100.8"] else label ∈ ["282", "283"]

/-- R-10, s. 185. Retraite Québec bears arbitration costs except witness or counsel costs. -/
def retirementAgencyArbitrationCostDuty (arbitrationCost witnessOrAttorneyCost : Prop) : Prop :=
  arbitrationCost ∧ ¬ witnessOrAttorneyCost

/-- R-10, s. 185.1. No prosecution for qualifying good-faith official act. -/
def pensionArbitratorGoodFaithProtection (arbitrator officialAct inDuties goodFaith : Prop) : Prop :=
  arbitrator ∧ officialAct ∧ inDuties ∧ goodFaith

/-- R-10, s. 186. Decision is binding and without statutory appeal. -/
def pensionArbitratorDecisionFinal (qualifyingArbitrationDecision : Prop) : Prop :=
  qualifyingArbitrationDecision

/-- R-10, s. 187. Employer withholding on covered payments. -/
def pensionContributionDeductionDuty (personCovered applicablePayment requiredAmountWithheld : Prop) : Prop :=
  (personCovered ∧ applicablePayment) → requiredAmountWithheld

/-- R-10, s. 188. Annual contribution report to Retraite Québec by March 1. -/
def annualEmployerReportTiming (onOrBeforeMarch1 contributionAmountAndRequiredDataIncluded : Prop) : Prop :=
  onOrBeforeMarch1 ∧ contributionAmountAndRequiredDataIncluded

/-- R-10, s. 189. Employer additional sum equals 10 percent of undeducted contributions. -/
def underdeductionPenalty (undeductedCents penaltyCents : Nat) : Prop :=
  10 * penaltyCents = undeductedCents

/-- R-10, s. 190. Retraite Québec refunds pre-1987 excess and interest without request. -/
def pre1987ExcessContributionRefund (year : Nat) (deductedInExcess : Prop) : Prop :=
  year < 1987 ∧ deductedInExcess

/-- R-10, s. 191. Ordinary employer refund of post-1986 excess deductions. -/
def post1986OrdinaryRefundDuty (year : Nat) (deductedInExcess ordinaryEmployerRefundCase : Prop) : Prop :=
  1986 < year ∧ deductedInExcess ∧ ordinaryEmployerRefundCase

/-- R-10, s. 191.1. Overdue employer contribution debt, penalty or interest payable with interest. -/
def overdueEmployerDebtBearsInterest (sumDueUnderChapter lateUnderRegulation : Prop) : Prop :=
  sumDueUnderChapter ∧ lateUnderRegulation

/-- R-10, s. 191.2. Sub-threshold annual discrepancy not treated as excess or shortfall after 1986. -/
def smallPost1986ContributionDifferenceDisregarded (year amount regulatoryThreshold : Nat) : Prop :=
  1986 < year ∧ amount < regulatoryThreshold

/-- R-10, s. 192. Ordinary-plan members with covered employment may be subject to special measures. -/
def specialMeasuresOrdinarilyAvailable (coveredEmploymentRelationship listedOrdinaryPlan : Prop) : Prop :=
  coveredEmploymentRelationship ∧ listedOrdinaryPlan

/-- R-10, s. 193. Deferred salary agreement limited to 4.5 years for qualifying leave. -/
def deferredSalaryAgreementGate (agreementWithEmployer qualifyingLeavePurpose : Prop) (monthsDeferred : Nat) : Prop :=
  agreementWithEmployer ∧ qualifyingLeavePurpose ∧ monthsDeferred ≤ 54

/-- R-10, s. 194. Withhold on agreed undeferred portion at prescribed percentage basis. -/
def deferredSalaryContributionBasis (useUndeferredSalary samePercentageAsAgreement : Prop) : Prop :=
  useUndeferredSalary ∧ samePercentageAsAgreement

/-- R-10, s. 195. Undeferred counterfactual salary and service used for pension. -/
def deferredSalaryPensionCreditProtected (usesCounterfactualFullSalaryBasis serviceCreditedAsFullSalary : Prop) : Prop :=
  usesCounterfactualFullSalaryBasis ∧ serviceCreditedAsFullSalary

/-- R-10, s. 196. Return only amounts actually contributed and contributions from which exempt. -/
def deferredSalaryRefundAmount (actualContributions exemptContributions : Nat) : Nat :=
  actualContributions + exemptContributions

/-- R-10, s. 197. Salary, service and contributions determined in prescribed manner on invalidity or end. -/
def deferredSalaryAgreementEnds (agreementNullOrEndsInSpecifiedCircumstances : Prop) : Prop :=
  agreementNullOrEndsInSpecifiedCircumstances

/-- R-10, s. 198. Ordinary added age/service calculation within five-year cap. -/
def ordinaryEarlyRetirementServiceAddition (serviceYears ageYears : Nat) : Nat :=
  min 5 (min (35 - serviceYears) (65 - ageYears))

/-- R-10, s. 198.1. Specified senior official may elect lesser added service. -/
def seniorOfficialMayElectSmallerAddition (coveredBySection198 seniorPositionCoveredByDirective : Prop) : Prop :=
  coveredBySection198 ∧ seniorPositionCoveredByDirective

/-- R-10, s. 199. Additional service deemed performed after July 1, 1982. -/
def earlyRetirementAddedServiceDateClass (addedServiceUnderChapter : Prop) : Prop :=
  addedServiceUnderChapter

/-- R-10, s. 200. Original plan applies without added age and service if death precedes payment entitlement. -/
def deathBeforeEarlyPensionTreatment (diedBeforePensionBecamePayable : Prop) : Prop :=
  diedBeforePensionBecamePayable

/-- R-10, s. 202.1. Saved cohorts despite December 31, 1991 sunset. -/
def earlyRetirementChapterSaved (specialSections215_1To215_5 alreadyAvailedOfChapter : Prop) : Prop :=
  specialSections215_1To215_5 ∨ alreadyAvailedOfChapter

/-- R-10, s. 203. Covered under-65 participant may temporarily increase pension. -/
def temporaryPensionSupplementEligibility (ageYears : Nat) (regulatoryCategory regulationConditionsMet : Prop) : Prop :=
  ageYears < 65 ∧ regulatoryCategory ∧ regulationConditionsMet

/-- R-10, s. 204. Positive growth above 3 percent indexes supplement annually. -/
def supplementIndexRateAboveThreshold (pensionIndexIncreaseBasisPoints : Nat) : Nat :=
  pensionIndexIncreaseBasisPoints - 300

/-- R-10, s. 205. Statutory reduction applies from month after age 65. -/
def supplementReductionAfter65 (monthFollowing65OrLater : Prop) : Prop :=
  monthFollowing65OrLater

/-- R-10, s. 206. Survivor calculation uses indexed ordinary plan pension. -/
def survivorBaseExcludesTemporaryAddition (personDied pensionUnderApplicablePlan : Prop) : Prop :=
  personDied ∧ pensionUnderApplicablePlan

/-- R-10, s. 208. Relevant return-to-work provisions apply to covered person age 65 or older. -/
def age65ReturnToWorkRules (ageYears : Nat) (coveredPensionableEmployment : Prop) : Prop :=
  65 ≤ ageYears ∧ coveredPensionableEmployment

/-- R-10, s. 209. When covered employment ends, deduct indexed §205 amount from indexed pension including §203 addition. -/
def reinstatedPensionNetOfIndexedReduction (reinstatedIncludingIndexedAddition indexedReduction : Int) : Int :=
  reinstatedIncludingIndexedAddition - indexedReduction

/-- R-10, s. 209.1. Transition order may operate retroactively up to 12 months for nonparticipants. -/
def supplementChapterRetroactivityGate (personAlreadyAvailedOfChapter : Prop) (monthsBeforeAdoption : Nat) : Prop :=
  ¬ personAlreadyAvailedOfChapter ∧ monthsBeforeAdoption ≤ 12

/-- R-10, s. 210. Chapter applies to reserve employee receiving only part salary. -/
def placedOnReserveCoverage (placedOnReserve receivesPartSalaryOnly : Prop) : Prop :=
  placedOnReserve ∧ receivesPartSalaryOnly

/-- R-10, s. 211. Prescribed deductions from covered reserve pay. -/
def reserveContributionDuty (salaryPaidToCoveredEmployee withheldPlanAmount : Prop) : Prop :=
  salaryPaidToCoveredEmployee → withheldPlanAmount

/-- R-10, s. 212. Counterfactual pensionable salary and full credited reserve years. -/
def pensionableReserveTreatment (baseUsesCounterfactualSalary eachReserveYearCredited : Prop) : Prop :=
  baseUsesCounterfactualSalary ∧ eachReserveYearCredited

/-- R-10, s. 213. Reserve refunds include only actual and exempt contributions. -/
def reserveRefundPrincipal (actualContributions exemptContributions : Nat) : Nat :=
  actualContributions + exemptContributions

/-- R-10, s. 213.1. Pre-retirement regime for covered teachers receiving at least half salary under agreement. -/
def teachingPreRetirementCoverage (teacherInSchoolServiceCentreOrBoard agreementWithEmployer : Prop) (actualSalary fullSalary : Nat) : Prop :=
  teacherInSchoolServiceCentreOrBoard ∧ agreementWithEmployer ∧ 0 < fullSalary ∧ fullSalary ≤ 2 * actualSalary

/-- R-10, s. 214. Regulations follow Retraite Québec consultation with specified committees. -/
def specialMeasuresRegulationConsultation (retirementAgencyConsultedPensionCommittees governmentMakesRegulations : Prop) : Prop :=
  retirementAgencyConsultedPensionCommittees ∧ governmentMakesRegulations

/-- R-10, s. 215. Application of measures may not increase plan contribution rate. -/
def specialMeasuresContributionRateProtection (previousRate proposedRate : Nat) : Prop :=
  proposedRate ≤ previousRate

end QuebecLaw.GovernmentEmployeesRetirement.Provisions421To525
