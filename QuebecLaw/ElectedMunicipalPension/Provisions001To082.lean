import Std.Internal.Rat

namespace QuebecLaw.ElectedMunicipalPension.Provisions001To082

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Identifies the plan’s beneficiaries and administrator. -/
def planEstablishedForCouncilMembers (c : Context) (electedCouncilMember retraiteQuebecAdministers : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (electedCouncilMember ∧ retraiteQuebecAdministers)

/-- Section 2. Captures municipal adhesion by by-law. -/
def localAdhesionByLaw (c : Context) (localMunicipality adhesionByLaw : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (localMunicipality ∧ adhesionByLaw)

/-- Section 3. Captures conditions requiring adhesion to this plan. -/
def exclusiveNewMunicipalPlan (c : Context) (localMunicipality noCouncilPensionPlan wishesToEstablishPlan : Prop) : Prop :=
  c.sectionApplies "3" ∧
    (localMunicipality ∧ noCouncilPensionPlan ∧ wishesToEstablishPlan)

/-- Section 4. Captures deemed adhesion for municipalities adhering to R-16 on December 31, 1988. -/
def deemedAdhesionOnTransition (c : Context) (localMunicipality adheredToR16AtCutoff : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (localMunicipality ∧ adheredToR16AtCutoff)

/-- Section 5. Captures the alternative plan cohort. -/
def priorPlanAdhesionRoute (c : Context) (localMunicipality otherCouncilPensionPlan : Prop) : Prop :=
  c.sectionApplies "5" ∧
    (localMunicipality ∧ otherCouncilPensionPlan)

/-- Section 6. Captures population threshold for mayor-only adhesion. -/
def mayorOnlyElection (c : Context) (localMunicipality : Prop) (population : Nat) : Prop :=
  c.sectionApplies "6" ∧
    (localMunicipality ∧ population < 20000)

/-- Section 7. Captures the trigger for maintaining mayor adhesion. -/
def populationIncreaseTrigger (c : Context) (existingMayorOnlyAdhesion : Prop) (population : Nat) : Prop :=
  c.sectionApplies "7" ∧
    (existingMayorOnlyAdhesion ∧ 20000 ≤ population)

/-- Section 8. Captures affirmative mayoral vote gate for mayor-only by-law. -/
def affirmativeMayorVote (c : Context) (localMunicipality mayorAffirmativelyVoted : Prop) (population : Nat) : Prop :=
  c.sectionApplies "8" ∧
    (localMunicipality ∧ population < 20000 ∧ mayorAffirmativelyVoted)

/-- Section 8.1. Captures authority for a warden-only adhesion by-law. -/
def electedWardenAdhesion (c : Context) (regionalCountyMunicipality wardenElectedUnderO9 byLaw : Prop) : Prop :=
  c.sectionApplies "8.1" ∧
    (regionalCountyMunicipality ∧ wardenElectedUnderO9 ∧ byLaw)

/-- Section 8.2. Captures election and resignation prerequisites. -/
def wardenContinuedParticipation (c : Context) (electedWarden resignationToStandEndedParticipation : Prop) : Prop :=
  c.sectionApplies "8.2" ∧
    (electedWarden ∧ resignationToStandEndedParticipation)

/-- Section 9. Captures December 30 ordinary cap in year of attaining 69. -/
def ordinaryParticipationCessation (c : Context) (yearAttaining69 finalOrdinaryParticipationDate : Nat) : Prop :=
  c.sectionApplies "9" ∧
    (finalOrdinaryParticipationDate = yearAttaining69 * 10000 + 1230)

/-- Section 10. Captures date and status for R-16 participation bar. -/
def postTransitionR16Bar (c : Context) (councilMember : Prop) (date : Nat) : Prop :=
  c.sectionApplies "10" ∧
    (councilMember ∧ 19881231 < date)

/-- Section 11. Captures qualifying new member for exclusive participation rule. -/
def newMemberOtherPlanBar (c : Context) (municipalCouncillor : Prop) (membershipStart : Nat) : Prop :=
  c.sectionApplies "11" ∧
    (municipalCouncillor ∧ 19881231 < membershipStart)

/-- Section 12. Captures prerequisite cohort for historic election. -/
def predecessorParticipantCohort (c : Context) (municipalityAdheresForMember councillorOn19881231 participatingInPriorPlan : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (municipalityAdheresForMember ∧ councillorOn19881231 ∧ participatingInPriorPlan)

/-- Section 13. Captures qualifying historical council status outside R-16. -/
def predecessorNonGeneralPlanCohort (c : Context) (municipalityAdheresForMember councillorOn19881231 participatingInR16 : Prop) : Prop :=
  c.sectionApplies "13" ∧
    (municipalityAdheresForMember ∧ councillorOn19881231 ∧ ¬ participatingInR16)

/-- Section 14. Captures start of participation following missed notice deadline. -/
def lateNoticeParticipationOnAdhesion (c : Context) (section12Or13Member timelyNotice : Prop) (adhesionDate participationStart : Nat) : Prop :=
  c.sectionApplies "14" ∧
    (section12Or13Member ∧ ¬ timelyNotice ∧ participationStart = adhesionDate)

/-- Section 15. Captures trigger for refund of employer and employee contributions. -/
def refundNoticeTrigger (c : Context) (validNoticeUnder12Or13 : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (validNoticeUnder12Or13)

/-- Section 16. Captures annual pensionable salary basis for participation. -/
def annualPensionableSalaryBasis (c : Context) (creditedService pensionableSalaryPaidInYear : Prop) : Prop :=
  c.sectionApplies "16" ∧
    (creditedService ∧ pensionableSalaryPaidInYear)

/-- Section 17. Captures one pensionable remuneration source. -/
def councilRemunerationCategory (c : Context) (paidForCouncilFunction : Prop) : Prop :=
  c.sectionApplies "17" ∧
    (paidForCouncilFunction)

/-- Section 18. Captures an express statutory route for mandatary status. -/
def statutoryMandataryCategory (c : Context) (bodyDeclaredMandataryByLaw : Prop) : Prop :=
  c.sectionApplies "18" ∧
    (bodyDeclaredMandataryByLaw)

/-- Section 19. Captures designation elements for a supramunicipal body. -/
def governmentDesignation (c : Context) (commissionOrCouncilCreatedByLaw qualifyingMajority designationByOrder : Prop) : Prop :=
  c.sectionApplies "19" ∧
    (commissionOrCouncilCreatedByLaw ∧ qualifyingMajority ∧ designationByOrder)

/-- Section 20. Captures obligation trigger for the portion paid by the body. -/
def bodySalaryObligation (c : Context) (mandataryOrSupramunicipal paysPartOfPensionableSalary : Prop) : Prop :=
  c.sectionApplies "20" ∧
    (mandataryOrSupramunicipal ∧ paysPartOfPensionableSalary)

/-- Section 21. Captures annual service credit conditions. -/
def ordinaryServiceCredit (c : Context) (participatedInCalendarYear sumsRefunded : Prop) : Prop :=
  c.sectionApplies "21" ∧
    (participatedInCalendarYear ∧ ¬ sumsRefunded)

/-- Section 22. Captures both continuity requirements for section 21. -/
def reelectionContinuity (c : Context) (reelectedAtSpecifiedElection timelyOath : Prop) : Prop :=
  c.sectionApplies "22" ∧
    (reelectedAtSpecifiedElection ∧ timelyOath)

/-- Section 23. Captures basic verified-rate annual calculation. -/
def annualWithholdingRate (c : Context) (pensionableSalary contributionRate amount : Rat) : Prop :=
  c.sectionApplies "23" ∧
    (amount = pensionableSalary * contributionRate)

/-- Section 24. Identifies contributions protected from alienation and seizure. -/
def protectedParticipantContributions (c : Context) (participantContribution : Prop) : Prop :=
  c.sectionApplies "24" ∧
    (participantContribution)

/-- Section 25. Captures funding duty above contributions and accrued interest. -/
def municipalJointFundingDuty (c : Context) (municipalityAdheres : Prop) (remainingFundingRequired : Rat) : Prop :=
  c.sectionApplies "25" ∧
    (municipalityAdheres ∧ 0 < remainingFundingRequired)

/-- Section 26. Captures remittance multiplication. -/
def provisionalContribution (c : Context) (participantContribution factor provisionalAmount : Rat) : Prop :=
  c.sectionApplies "26" ∧
    (provisionalAmount = participantContribution * factor)

/-- Section 27. Captures ordinary age and service threshold. -/
def ordinaryPensionEligibility (c : Context) (ceasedCouncilMembership : Prop) (age years : Rat) : Prop :=
  c.sectionApplies "27" ∧
    (ceasedCouncilMembership ∧ 60 ≤ age ∧ 2 ≤ years)

/-- Section 27.1. Captures deemed cessation for enumerated provisions. -/
def compensationProgramCessation (c : Context) (verifiedEligibleProgram : Prop) (programEnd deemedCessation : Nat) : Prop :=
  c.sectionApplies "27.1" ∧
    (verifiedEligibleProgram ∧ deemedCessation = programEnd)

/-- Section 28. Captures pension grant on December 31 of age-69 year with at least two years of service. -/
def age69PensionDate (c : Context) (creditedYears : Rat) (yearAttaining69 grantDate : Nat) : Prop :=
  c.sectionApplies "28" ∧
    (2 ≤ creditedYears ∧ grantDate = yearAttaining69 * 10000 + 1231)

/-- Section 29. Captures post-1991 credit rate. -/
def post1991PensionCredit (c : Context) (verifiedCreditedService : Prop) (serviceYear : Nat) (pensionableSalary pensionCredit : Rat) : Prop :=
  c.sectionApplies "29" ∧
    (verifiedCreditedService ∧ 1992 ≤ serviceYear ∧ pensionCredit = pensionableSalary * 2 / 100)

/-- Section 30. Captures annual January boundaries. -/
def indexationJanuaryWindow (c : Context) (creditGrantDate pensionPayableDate januaryIndexDate : Nat) : Prop :=
  c.sectionApplies "30" ∧
    (creditGrantDate < januaryIndexDate ∧ januaryIndexDate < pensionPayableDate ∧ januaryIndexDate % 10000 = 101)

/-- Section 31. Captures sum of adjusted pension credits. -/
def annualPensionSum (c : Context) (adjustedCredits : List Rat) (annualPension : Rat) : Prop :=
  c.sectionApplies "31" ∧
    (annualPension = adjustedCredits.foldl (· + ·) 0)

/-- Section 35. Captures external Québec Pension Plan dependency. -/
def annualIndexation (c : Context) (verifiedAdjustmentTimeAndRate : Prop) : Prop :=
  c.sectionApplies "35" ∧
    (verifiedAdjustmentTimeAndRate)

/-- Section 36. Captures default application-based payability date. -/
def applicationPayability (c : Context) (entitled : Prop) (applicationDay firstPayableDay : Nat) : Prop :=
  c.sectionApplies "36" ∧
    (entitled ∧ firstPayableDay = applicationDay)

/-- Section 37. Captures shared periodic payment rule across archive editions. -/
def periodicPensionTiming (c : Context) (entitlementContinues r10PaymentTiming : Prop) : Prop :=
  c.sectionApplies "37" ∧
    (entitlementContinues ∧ r10PaymentTiming)

/-- Section 38. Captures shared discretion gate across archive editions. -/
def actuarialCashPaymentGate (c : Context) (beneficiaryApplied pensionPayable : Prop) (annualBenefits section79Ceiling : Rat) : Prop :=
  c.sectionApplies "38" ∧
    (beneficiaryApplied ∧ pensionPayable ∧ annualBenefits ≤ section79Ceiling)

/-- Section 39. Captures default continued pension and no new participation. -/
def returnToCouncilDefault (c : Context) (pensioner againInAdheringCouncil electedToParticipate : Prop) : Prop :=
  c.sectionApplies "39" ∧
    (pensioner ∧ againInAdheringCouncil ∧ ¬ electedToParticipate)

/-- Section 40. Captures greater-of comparison under section 39 second-paragraph route. -/
def greaterPensionComparison (c : Context) (verifiedRecomputed verifiedUninterrupted resultingPension : Rat) : Prop :=
  c.sectionApplies "40" ∧
    (resultingPension = (if verifiedRecomputed ≤ verifiedUninterrupted then verifiedUninterrupted else verifiedRecomputed))

/-- Section 41. Captures first day of month after pensioner’s death using month index. -/
def ordinaryDeathPaymentEnd (c : Context) (deathMonth endMonth : Nat) : Prop :=
  c.sectionApplies "41" ∧
    (endMonth = deathMonth + 1)

/-- Section 42. Captures 50 percent protected amount in support-debt case. -/
def supportDebtProtectedFraction (c : Context) (debtForSupport : Prop) (coveredPayment protectedAmount : Rat) : Prop :=
  c.sectionApplies "42" ∧
    (debtForSupport ∧ protectedAmount = coveredPayment / 2)

/-- Section 43. Captures 60 percent rate on verified pension basis. -/
def survivorPensionRate (c : Context) (verifiedSurvivorEntitlement : Prop) (base survivor : Rat) : Prop :=
  c.sectionApplies "43" ∧
    (verifiedSurvivorEntitlement ∧ survivor = base * 60 / 100)

/-- Section 44. Captures marriage and civil union categories. -/
def formalSpouseCategory (c : Context) (married civilUnion : Prop) : Prop :=
  c.sectionApplies "44" ∧
    (married ∨ civilUnion)

/-- Section 45. Captures first-day next-month end using month indices. -/
def spouseLifetimePensionEnd (c : Context) (deathMonth endMonth : Nat) : Prop :=
  c.sectionApplies "45" ∧
    (endMonth = deathMonth + 1)

/-- Section 46. Captures filing prerequisite for surviving spouse pension. -/
def survivorApplicationRequirement (c : Context) (filedWithRetraiteQuebec : Prop) : Prop :=
  c.sectionApplies "46" ∧
    (filedWithRetraiteQuebec)

/-- Section 47. Captures comparison and residual amount for successors. -/
def positiveDifferenceToSuccessors (c : Context) (benefitsPaid netContributions excess : Rat) : Prop :=
  c.sectionApplies "47" ∧
    (benefitsPaid < netContributions ∧ excess = netContributions - benefitsPaid)

/-- Section 48. Captures death before two credited years subject to section 53 refund. -/
def deathRefundShortService (c : Context) (died alreadyRefundedUnder53 : Prop) (service : Rat) : Prop :=
  c.sectionApplies "48" ∧
    (died ∧ ¬ alreadyRefundedUnder53 ∧ service < 2)

/-- Section 49. Captures age and service thresholds subject to section 52 refund. -/
def deathActuarialRefundGate (c : Context) (died alreadyRefundedUnder52 : Prop) (age service : Rat) : Prop :=
  c.sectionApplies "49" ∧
    (died ∧ ¬ alreadyRefundedUnder52 ∧ age < 60 ∧ 2 ≤ service)

/-- Section 50. Captures filing prerequisite for refunds under sections 47–49. -/
def refundFilingRequirement (c : Context) (filedWithRetraiteQuebec : Prop) : Prop :=
  c.sectionApplies "50" ∧
    (filedWithRetraiteQuebec)

/-- Section 51. Captures deferred-annuity-only route at eight years of service. -/
def deferredAnnuityOnly (c : Context) (ceasedCouncilMembership beforePensionEntitlement : Prop) (service : Rat) : Prop :=
  c.sectionApplies "51" ∧
    (ceasedCouncilMembership ∧ beforePensionEntitlement ∧ 8 ≤ service)

/-- Section 52. Captures service band for deferred annuity election. -/
def annuityElectionServiceBand (c : Context) (ceasedBeforePensionEntitlement : Prop) (service : Rat) : Prop :=
  c.sectionApplies "52" ∧
    (ceasedBeforePensionEntitlement ∧ 2 ≤ service ∧ service < 8)

/-- Section 53. Captures short-service refund-only route. -/
def refundOnlyServiceThreshold (c : Context) (ceasedCouncilMembership : Prop) (service : Rat) : Prop :=
  c.sectionApplies "53" ∧
    (ceasedCouncilMembership ∧ service < 2)

/-- Section 54. Captures pension calculation method for deferred annuity. -/
def annuityCalculationUsesPensionRules (c : Context) (verifiedSameCalculationAsPension : Prop) : Prop :=
  c.sectionApplies "54" ∧
    (verifiedSameCalculationAsPension)

/-- Section 54.1. Captures ordinary annual compounding with three section exceptions. -/
def ordinaryRefundCompoundInterest (c : Context) (section4or15or59 annuallyCompounded : Prop) : Prop :=
  c.sectionApplies "54.1" ∧
    (¬ section4or15or59 ∧ annuallyCompounded)

/-- Section 54.2. Captures timing of spousal waiver. -/
def waiverBeforeDeath (c : Context) (spouse : Prop) (waiverDay deathDay : Nat) : Prop :=
  c.sectionApplies "54.2" ∧
    (spouse ∧ waiverDay < deathDay)

/-- Section 55. Captures municipal by-law and interior dates of historic service window. -/
def historicCreditByLaw (c : Context) (municipalityAdheres qualifyingByLaw : Prop) (serviceDate : Nat) : Prop :=
  c.sectionApplies "55" ∧
    (municipalityAdheres ∧ qualifyingByLaw ∧ 19741231 < serviceDate ∧ serviceDate < 19890101)

/-- Section 56. Captures conditions for historic extension to former council members. -/
def byLawExtensionCohort (c : Context) (memberBefore1989 ceasedBy1989 receivesDisqualifyingPension : Prop) : Prop :=
  c.sectionApplies "56" ∧
    (memberBefore1989 ∧ ceasedBy1989 ∧ ¬ receivesDisqualifyingPension)

/-- Section 56.1. Captures nonrepeal and existing-right protection. -/
def protectedHistoricByLaw (c : Context) (byLawUnder55Or56 repealed limitsExistingRight : Prop) : Prop :=
  c.sectionApplies "56.1" ∧
    (byLawUnder55Or56 ∧ ¬ repealed ∧ ¬ limitsExistingRight)

/-- Section 57. Captures no prior participation route to historical service credit. -/
def historicalCreditWithoutPriorPlan (c : Context) (notParticipatingInPriorPlan creditedUnderByLaw : Prop) : Prop :=
  c.sectionApplies "57" ∧
    (notParticipatingInPriorPlan ∧ creditedUnderByLaw)

/-- Section 58. Captures year’s annualized January 1 pensionable salary base. -/
def januarySalaryBase (c : Context) (annualizedJanuary1Salary valuationSalary : Rat) : Prop :=
  c.sectionApplies "58" ∧
    (valuationSalary = annualizedJanuary1Salary)

/-- Section 59. Captures existing plan participation route to historical service credit. -/
def historicalCreditWithPriorPlan (c : Context) (priorCouncilPlanParticipant qualifyingPeriod : Prop) : Prop :=
  c.sectionApplies "59" ∧
    (priorCouncilPlanParticipant ∧ qualifyingPeriod)

/-- Section 59.1. Captures contribution obligation for uncovered salary. -/
def contributionOnUncoveredSalary (c : Context) (usesSection59 salaryPortionWithoutPriorContributions : Prop) : Prop :=
  c.sectionApplies "59.1" ∧
    (usesSection59 ∧ salaryPortionWithoutPriorContributions)

/-- Section 59.2. Captures prerequisite for historic credit pension. -/
def pensionEligibilityForSection56Cohort (c : Context) (section56SecondParagraphCohort entitledUnder27 : Prop) : Prop :=
  c.sectionApplies "59.2" ∧
    (section56SecondParagraphCohort ∧ entitledUnder27)

/-- Section 60. Captures municipal-equivalent obligations for body-paid salary. -/
def bodyObligationsForHistoricCredit (c : Context) (mandataryOrSupramunicipal creditsBasedOnSalaryPaidByBody : Prop) : Prop :=
  c.sectionApplies "60" ∧
    (mandataryOrSupramunicipal ∧ creditsBasedOnSalaryPaidByBody)

/-- Section 61. Captures five-year cap and no delay beyond pension payment. -/
def instalmentTimeLimit (c : Context) (verifiedDurationYears : Rat) (lastPaymentDay pensionPaidDay : Nat) : Prop :=
  c.sectionApplies "61" ∧
    (verifiedDurationYears ≤ 5 ∧ lastPaymentDay ≤ pensionPaidDay)

/-- Section 62. Captures statutory deemed participation for credited service. -/
def deemedParticipation (c : Context) (creditedUnder55Through61 : Prop) : Prop :=
  c.sectionApplies "62" ∧
    (creditedUnder55Through61)

/-- Section 63. Captures shared authorization and counterpart requirements for transfer agreement. -/
def governmentAuthorizedTransfer (c : Context) (governmentAuthorized qualifyingCounterparties : Prop) : Prop :=
  c.sectionApplies "63" ∧
    (governmentAuthorized ∧ qualifyingCounterparties)

/-- Section 63.0.1. Captures first-paragraph redemption gate and historic dates. -/
def historicIndividualRedemption (c : Context) (municipalCouncilMember planAppliesToMember servedDuringPeriod alreadyCredited : Prop) (date : Nat) : Prop :=
  c.sectionApplies "63.0.1" ∧
    (municipalCouncilMember ∧ planAppliesToMember ∧ servedDuringPeriod ∧ ¬ alreadyCredited ∧ 19741231 < date ∧ date < 19890101)

/-- Section 63.0.2. Captures written application and copy forwarding. -/
def individualRedemptionWriting (c : Context) (writingSentToRetraiteQuebec copyForwardedToMunicipality : Prop) : Prop :=
  c.sectionApplies "63.0.2" ∧
    (writingSentToRetraiteQuebec ∧ copyForwardedToMunicipality)

/-- Section 63.0.3. Captures full applicant-borne cost. -/
def individualBearsRedemptionCost (c : Context) (fullVerifiedCost amountPayable : Rat) : Prop :=
  c.sectionApplies "63.0.3" ∧
    (amountPayable = fullVerifiedCost)

/-- Section 63.0.4. Captures deemed participation and surplus exclusion. -/
def serviceCreditDeemingExceptSurplus (c : Context) (creditedUnderChapter purposeSurplusPayment : Prop) : Prop :=
  c.sectionApplies "63.0.4" ∧
    (creditedUnderChapter ∧ ¬ purposeSurplusPayment)

/-- Section 63.0.5. Captures first-paragraph historic northern village redemption conditions. -/
def historicNorthernVillageRedemption (c : Context) (northernVillageCouncilMember coveredByMunicipality servedDuringPeriod didNotParticipate : Prop) (date : Nat) : Prop :=
  c.sectionApplies "63.0.5" ∧
    (northernVillageCouncilMember ∧ coveredByMunicipality ∧ servedDuringPeriod ∧ didNotParticipate ∧ 19881231 < date ∧ date < 20020101)

/-- Section 63.0.6. Captures written application and municipal copy. -/
def northernRedemptionWrittenApplication (c : Context) (writtenApplicationToRetraiteQuebec copyForwardedToMunicipality : Prop) : Prop :=
  c.sectionApplies "63.0.6" ∧
    (writtenApplicationToRetraiteQuebec ∧ copyForwardedToMunicipality)

/-- Section 63.0.7. Captures January 1, 2001 annualized salary for pre-2002 redemption. -/
def pre2002SalaryBase (c : Context) (serviceYear : Nat) (salaryAnnualizedAt20010101 deemedSalary : Rat) : Prop :=
  c.sectionApplies "63.0.7" ∧
    (serviceYear < 2002 ∧ deemedSalary = salaryAnnualizedAt20010101)

/-- Section 63.0.7.1. Captures earliest annual indexation date. -/
def northernCreditIndexationStart (c : Context) (qualifyingCredit : Prop) (date : Nat) : Prop :=
  c.sectionApplies "63.0.7.1" ∧
    (qualifyingCredit ∧ 20020101 ≤ date)

/-- Section 63.0.8. Captures full applicant-borne redemption cost. -/
def northernApplicantBearsCost (c : Context) (verifiedEntireCost amountPayable : Rat) : Prop :=
  c.sectionApplies "63.0.8" ∧
    (amountPayable = verifiedEntireCost)

/-- Section 63.0.9. Captures deemed participation except for surplus payments. -/
def northernDeemedParticipation (c : Context) (creditedUnderChapter purposeSurplusPayment : Prop) : Prop :=
  c.sectionApplies "63.0.9" ∧
    (creditedUnderChapter ∧ ¬ purposeSurplusPayment)

end QuebecLaw.ElectedMunicipalPension.Provisions001To082
