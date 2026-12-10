import Std.Internal.Rat

namespace QuebecLaw.MunicipalPensionSustainability.Provisions001To037

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- S-2.1.1, s. 1. Ordinary municipal defined-benefit plan coverage. -/
def ordinaryPensionPlanScope (law : Applicability)
    (definedBenefit governedBySupplementalAct establishedByMunicipalBody : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (definedBenefit ∧ governedBySupplementalAct ∧ establishedByMunicipalBody)

/-- S-2.1.1, s. 2. Municipality and two municipal agency or board categories. -/
def municipalBodySelectedClasses (law : Applicability)
    (municipality statutoryAgent majorityCouncilBoard : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (municipality ∨ statutoryAgent ∨ majorityCouncilBoard)

/-- S-2.1.1, s. 3. Identifies the named plan excluded from coverage. -/
def jamesBayPlanExclusion (law : Applicability)
    (isNamedJamesBayPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (isNamedJamesBayPlan)

/-- S-2.1.1, s. 4. Complete valuation based on the required snapshot and timely transmission. -/
def initialValuationAndFiling (law : Applicability)
    (completeValuation basedOnDecember2013Data filedByDecember2014 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (completeValuation ∧ basedOnDecember2013Data ∧ filedByDecember2014)

/-- S-2.1.1, s. 5. Subtracts qualifying reserve and stabilization amounts from identified deficiencies. -/
def reserveGainsDeficiencyDeduction (law : Applicability)
    (identifiedDeficiency classifiedDeductibleAmounts adjustedDeficiency : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (adjustedDeficiency = identifiedDeficiency - classifiedDeductibleAmounts)

/-- S-2.1.1, s. 6. Separate restructuring provisions for the two service periods. -/
def separateServicePeriods (law : Applicability)
    (agreementReached distinctPost2013Rules distinctRulesThrough2013 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (agreementReached ∧ distinctPost2013Rules ∧ distinctRulesThrough2013)

/-- S-2.1.1, s. 7. Equal sharing of current service contributions and related deficiencies. -/
def equalCurrentContributionAndDeficiencyShares (law : Applicability)
    (contribution employerContribution memberContribution deficiency employerDeficiency memberDeficiency : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (employerContribution = contribution/2 ∧ memberContribution = contribution/2 ∧ employerDeficiency = deficiency/2 ∧ memberDeficiency = deficiency/2)

/-- S-2.1.1, s. 8. Base payroll percentage ceiling before permitted adjustments. -/
def basePayrollContributionLimit (law : Applicability)
    (policeOrFire : Bool)
    (contribution payroll : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 < payroll ∧ contribution ≤ payroll * (if policeOrFire then 20/100 else 18/100))

/-- S-2.1.1, s. 9. Minimum ten percent of unadjusted current service contribution. -/
def stabilizationContributionMinimum (law : Applicability)
    (currentServiceExcludingAdverseDeviation contribution : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (currentServiceExcludingAdverseDeviation/10 ≤ contribution)

/-- S-2.1.1, s. 10. Allows both groups to stop contributing when the fund reaches its required value. -/
def ceaseStabilizationAtTarget (law : Applicability)
    (fundValue target : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (target ≤ fundValue)

/-- S-2.1.1, s. 11. Bars automatic indexation with ad hoc indexation conditioned on identified surplus. -/
def retirementIndexationGate (law : Applicability)
    (automatic adHoc surplusShown : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ automatic ∧ (adHoc → surplusShown))

/-- S-2.1.1, s. 12. Ordinary equal split of the pre-2014 active-member deficiency. -/
def pre2014ActiveDeficiencyShare (law : Applicability)
    (identifiedActiveDeficiency municipalShare activeMemberShare : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (municipalShare = identifiedActiveDeficiency/2 ∧ activeMemberShare = identifiedActiveDeficiency/2)

/-- S-2.1.1, s. 13. Bars automatic indexation for prior service and conditions ad hoc indexation on surplus. -/
def priorServiceIndexationGate (law : Applicability)
    (automatic adHoc qualifyingLaterSurplus : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ automatic ∧ (adHoc → qualifyingLaterSurplus))

/-- S-2.1.1, s. 14. Reduces the active members’ share by the value of abolished automatic indexation. -/
def abolitionReducesActiveDeficiency (law : Applicability)
    (originalShare abolitionValue revisedShare : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (revisedShare = (if abolitionValue < originalShare then originalShare - abolitionValue else 0))

/-- S-2.1.1, s. 15. Allocates later-identified pre-2014 deficiencies to the municipal body. -/
def newHistoricalServiceDeficiencyBearer (law : Applicability)
    (priorService laterValuation : Prop)
    (deficiency municipalShare : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (priorService ∧ laterValuation ∧ municipalShare = deficiency)

/-- S-2.1.1, s. 16. Archived sharing rule with equal split as default and 55 percent municipal cap. -/
def archivedRetireeDeficiencySplit (law : Applicability)
    (archivedSuspensionLegallyApplicable approvedHigherMunicipalShare : Prop)
    (deficiency municipalShare retireeShare : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (archivedSuspensionLegallyApplicable ∧ deficiency = municipalShare + retireeShare ∧ deficiency/2 ≤ municipalShare ∧ municipalShare ≤ deficiency * (55/100) ∧ (municipalShare > deficiency/2 → approvedHigherMunicipalShare))

/-- S-2.1.1, s. 17. Advance information and hearing opportunity before archived suspension decision. -/
def retireeHearingProcedure (law : Applicability)
    (notifiedBeforeDecision offeredOpportunityToBeHeard convenedToInformationMeeting : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (notifiedBeforeDecision ∧ offeredOpportunityToBeHeard ∧ convenedToInformationMeeting)

/-- S-2.1.1, s. 18. Identifies active-member benefits potentially amended under the general power. -/
def nonNormalBenefitAmendmentGate (law : Applicability)
    (activeMember benefitIsNormalPension : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (activeMember ∧ ¬ benefitIsNormalPension)

/-- S-2.1.1, s. 19. Higher actuarial valuation measure and next-day full payment. -/
def additionalObligationValueAndDueDate (law : Applicability)
    (solvency funding amount : Rat)
    (valuationDay dueDay : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (amount = (if funding < solvency then solvency else funding) ∧ dueDay = valuationDay + 1)

/-- S-2.1.1, s. 20. Fiscal-rule condition on paying contributions from surplus and service-period separation. -/
def contributionPaymentFromSurplus (law : Applicability)
    (usedForContribution fiscalRuleRequires distinctUseByServicePeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((usedForContribution → fiscalRuleRequires) ∧ distinctUseByServicePeriod)

/-- S-2.1.1, s. 21. Classifies amendments exempt from Supplemental Pension Plans Act sections 20 and 21. -/
def supplementalActAmendmentExclusion (law : Applicability)
    (amendmentUnderThisAct : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amendmentUnderThisAct)

/-- S-2.1.1, s. 22. Applies section 4 valuation to the named plan. -/
def namedMunicipalPlanValuation (law : Applicability)
    (isNamedMunicipalEmployeesPlan completeSection4Valuation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (isNamedMunicipalEmployeesPlan ∧ completeSection4Valuation)

/-- S-2.1.1, s. 23. Ten percent stabilization rate unless the competent bodies agree to a higher rate. -/
def namedPlanStabilizationRate (law : Applicability)
    (higherRateAgreed : Prop)
    (rate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (1/10 ≤ rate ∧ (1/10 < rate → higherRateAgreed))

/-- S-2.1.1, s. 24. Lists the additional sections applied to the municipal employees’ pension plan. -/
def namedPlanCrossReferences (law : Applicability)
    (sectionNumber : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (sectionNumber = 21 ∨ sectionNumber = 53 ∨ (68 ≤ sectionNumber ∧ sectionNumber ≤ 74))

/-- S-2.1.1, s. 25. Ordinary February 1 2015 negotiation start deadline using YYYYMMDD dates. -/
def ordinaryNegotiationCommencement (law : Applicability)
    (startDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (startDate ≤ 20150201)

/-- S-2.1.1, s. 26. January 1 2016 deadline for the fully funded branch. -/
def alternateNegotiationFullyFundedRoute (law : Applicability)
    (agreementAt2013Cutoff agreementAt2014Cutoff coveredParties fullyFundedOnSection4Valuation : Prop)
    (startDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (agreementAt2013Cutoff ∧ agreementAt2014Cutoff ∧ coveredParties ∧ fullyFundedOnSection4Valuation ∧ startDate ≤ 20160101)

/-- S-2.1.1, s. 27. Permits separate or joint negotiation under usual rules. -/
def multipleAssociationNegotiations (law : Applicability)
    (multipleAssociations separateOrJointUnderUsualRules : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (multipleAssociations ∧ separateOrJointUnderUsualRules)

/-- S-2.1.1, s. 28. Diligent good-faith negotiation directed at agreement within twelve months. -/
def negotiationConductAndTime (law : Applicability)
    (diligent goodFaith : Prop)
    (months : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (diligent ∧ goodFaith ∧ months ≤ 12)

/-- S-2.1.1, s. 29. Joint request, three-month extension and one-renewal limit. -/
def ministerialNegotiationExtension (law : Applicability)
    (jointRequest : Prop)
    (months renewalCount : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (jointRequest ∧ months = 3 ∧ renewalCount ≤ 1)

/-- S-2.1.1, s. 30. Failure notice goes to the conciliator if appointed and to the Minister otherwise. -/
def negotiationFailureNoticeRecipient (law : Applicability)
    (conciliatorAppointed notifyConciliator : Bool) : Prop :=
  law.verifiedArchivedApplicability ∧ (notifyConciliator = conciliatorAppointed)

/-- S-2.1.1, s. 31. Joint selection from the ministerial list or appointment on disagreement. -/
def negotiationConciliatorSelection (law : Applicability)
    (jointlyChosenFromList ministerAppointedOnDisagreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (jointlyChosenFromList ∨ ministerAppointedOnDisagreement)

/-- S-2.1.1, s. 32. Starting conciliation leaves the negotiation deadline unchanged. -/
def unchangedPeriodDuringConciliation (law : Applicability)
    (priorEnd conciliationEnd : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (conciliationEnd = priorEnd)

/-- S-2.1.1, s. 33. Parties must attend every meeting when convened by conciliator. -/
def conciliationMeetingAttendance (law : Applicability)
    (convenedByConciliator partiesAttended : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (convenedByConciliator → partiesAttended)

/-- S-2.1.1, s. 34. Equal cost and fee split. -/
def equalConciliationCosts (law : Applicability)
    (cost firstParty secondParty : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (firstParty = cost/2 ∧ secondParty = cost/2)

/-- S-2.1.1, s. 35. Report to the responsible minister after complete agreement. -/
def completeConciliationAgreementReport (law : Applicability)
    (agreementOnAllSubmittedMatters reportToResponsibleMinister : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (agreementOnAllSubmittedMatters ∧ reportToResponsibleMinister)

/-- S-2.1.1, s. 36. Two triggers for the conciliator’s report to the parties. -/
def conciliationFailureReportGate (law : Applicability)
    (negotiationExpired agreementNotAchievable : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (negotiationExpired ∨ agreementNotAchievable)

/-- S-2.1.1, s. 37. Ordinary arbitration appointment trigger and the two early routes. -/
def arbitratorAppointmentGate (law : Applicability)
    (expired agreementSent jointEarlyRequest receivedConciliatorReport : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((expired ∧ ¬ agreementSent) ∨ jointEarlyRequest ∨ receivedConciliatorReport)

end QuebecLaw.MunicipalPensionSustainability.Provisions001To037
