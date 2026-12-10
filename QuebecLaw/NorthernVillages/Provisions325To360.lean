namespace QuebecLaw.NorthernVillages.Provisions325To360

/-- V-6.1, s. 280.2. Written notice after resignation to both recipients. -/
def postResignationPensionNoticeTimely (qualifyingChairOrViceChair writtenNoticeToBothRecipients withinThirtyDays : Prop) : Prop := qualifyingChairOrViceChair ∧ writtenNoticeToBothRecipients ∧ withinThirtyDays

/-- V-6.1, s. 280.3. Election notice to village, Regional Government and Retraite Québec. -/
def participationElectionNotice (executiveChair villageCouncilMember villageHasNotJoinedForChair writtenNoticeToAllThree : Prop) : Prop := executiveChair ∧ villageCouncilMember ∧ villageHasNotJoinedForChair ∧ writtenNoticeToAllThree

/-- V-6.1, s. 281. Alternative pension fixed by minister and paid by Regional Government. -/
def ministerFixedPensionEntitlement (executiveCommitteeMember participatingInMunicipalOfficersPlan : Prop) : Prop := executiveCommitteeMember ∧ ¬ participatingInMunicipalOfficersPlan

/-- V-6.1, s. 282. Executive committee power to require needed information directly. -/
def committeeMayRequireOfficerInformation (regionalOfficer informationNeeded : Prop) : Prop := regionalOfficer ∧ informationNeeded

/-- V-6.1, s. 283. Council approval and statutory compliance conditions for executive committee internal management resolutions. -/
def internalManagementResolutionAllowed (councilApproved compliesWithAct : Prop) : Prop := councilApproved ∧ compliesWithAct

/-- V-6.1, s. 284. All four submission classes. -/
def submissionForCouncilApprovalRequired (appropriationOrCreditRequest transferOfVotedFunds franchiseOrPrivilegeRecommendation classificationAndSalaryPlan : Prop) : Prop := appropriationOrCreditRequest ∨ transferOfVotedFunds ∨ franchiseOrPrivilegeRecommendation ∨ classificationAndSalaryPlan

/-- V-6.1, s. 285. Report duty on request of four council members. -/
def committeeReportRequired (requestingMembers : Nat) (withinCommitteeCompetenceOrQuestionSubmittedByCouncil : Prop) : Prop := 4 ≤ requestingMembers ∧ withinCommitteeCompetenceOrQuestionSubmittedByCouncil

/-- V-6.1, s. 286. Strict $5,000 threshold or unbudgeted expense. -/
def draftContractSubmissionRequired (expenseDollars : Nat) (budgeted : Prop) : Prop := 5000 < expenseDollars ∨ ¬ budgeted

/-- V-6.1, s. 286.1. Defined ordinance object and ceiling with bylaw exception. -/
def delegatedCouncilFunctionAllowed (councilOrdinanceCoversObject bylawPassage : Prop) (expense ceiling : Nat) : Prop := councilOrdinanceCoversObject ∧ ¬ bylawPassage ∧ expense ≤ ceiling

/-- V-6.1, s. 286.2. Implementation power. -/
def committeeMayImplementCouncilAgreement (agreementMadeByCouncil : Prop) : Prop := agreementMadeByCouncil

/-- V-6.1, s. 287. Use without further council approval for the voted purpose, subject to applicable exceptions. -/
def committeeMayUseVotedAppropriation (councilVoted withinOriginalPurpose exceptionApplies : Prop) : Prop := councilVoted ∧ withinOriginalPurpose ∧ ¬ exceptionApplies

/-- V-6.1, s. 288. Payment authorization duty. -/
def mustAuthorizeRegionalPayment (sumDueByRegionalGovernment statutoryFormalitiesRestrictionsAndConditionsObserved : Prop) : Prop := sumDueByRegionalGovernment ∧ statutoryFormalitiesRestrictionsAndConditionsObserved

/-- V-6.1, s. 289. Ex officio committee membership. -/
def chairIsExOfficioMember (committeeConstitutedByRegionalGovernment : Prop) : Prop := committeeConstitutedByRegionalGovernment

/-- V-6.1, s. 290. Vice-chair substitution triggers. -/
def viceChairExercisesChairPowers (chairAbsent chairUnableToAct : Prop) : Prop := chairAbsent ∨ chairUnableToAct

/-- V-6.1, s. 291. Fallback choice from members present when neither chair nor vice-chair can preside. -/
def membersChooseTemporaryPresider (chairUnavailableOrOfficeVacant viceChairUnavailableOrOfficeVacant : Prop) : Prop := chairUnavailableOrOfficeVacant ∧ viceChairUnavailableOrOfficeVacant

/-- V-6.1, s. 292. Meeting details fixed by §283 resolution. -/
def meetingMatchesResolution (placeMatches timeMatches dayMatches : Prop) : Prop := placeMatches ∧ timeMatches ∧ dayMatches

/-- V-6.1, s. 293. Three-member quorum. -/
def executiveQuorum (present : Nat) : Prop := 3 ≤ present

/-- V-6.1, s. 294. Remote participation, voting and deemed presence conditions. -/
def remoteMemberDeemedPresent (circumstancesJustify allParticipantsCanHearEachOther secretaryPhysicallyPresentAtFixedPlaceAndTime : Prop) : Prop := circumstancesJustify ∧ allParticipantsCanHearEachOther ∧ secretaryPhysicallyPresentAtFixedPlaceAndTime

/-- V-6.1, s. 295. One vote per member. -/
def executiveVotesPerMember : Nat := 1

/-- V-6.1, s. 296. Dual signatures for reports and resolutions. -/
def reportOrResolutionSigned (signedByPresiderAtAdoption signedBySecretary : Prop) : Prop := signedByPresiderAtAdoption ∧ signedBySecretary

/-- V-6.1, s. 296.1. 2026 indexed amounts in order: basic, speaker, deputy-speaker, executive chair, vice-chair and other executive member. English executive chair annotation prints $120.930, interpreted via French 120 930 $. General entitlement and role aggregation remain open. -/
def councilFunctionRemuneration2026 (function : Fin 6) : Nat := [18221, 2647, 1326, 120930, 89659, 33126][function]

/-- V-6.1, s. 296.2. Lesser-of cap with precomputed half-remuneration and remaining municipal capacity. -/
def expenseIndemnity (halfRegionalRemuneration remainingMunicipalIndemnityCapacity : Nat) : Nat := min halfRegionalRemuneration remainingMunicipalIndemnityCapacity

/-- V-6.1, s. 296.3. Regional Government determines payment conditions. -/
def regionalMaySetPaymentConditions (remunerationOrIndemnity : Prop) : Prop := remunerationOrIndemnity

/-- V-6.1, s. 296.4. Upward CPI index with nearest-integer rounding, half up. -/
def cpiIndexedAmount (previousAmount priorDecemberCpi relevantDecemberCpi : Nat) : Option Nat :=
  if 0 < priorDecemberCpi ∧ priorDecemberCpi < relevantDecemberCpi then
    some ((2 * previousAmount * relevantDecemberCpi + priorDecemberCpi) / (2 * priorDecemberCpi))
  else
    none

/-- V-6.1, s. 296.5. No-increase fallback. -/
def amountWhenIncreaseImpossible (previousAmount : Nat) : Nat := previousAmount

/-- V-6.1, s. 296.6. Gazette timing and content. -/
def indexationNoticeCompliant (beforeFiscalYear inOfficialGazette statesRateOrNoIncrease statesApplicableAmounts : Prop) : Prop := beforeFiscalYear ∧ inOfficialGazette ∧ statesRateOrNoIncrease ∧ statesApplicableAmounts

/-- V-6.1, s. 296.7. Eligibility for T-11.001 §30.1 severance. -/
def severanceAllowanceEligible (executiveChairOrViceChair municipalOfficerPensionParticipant : Prop) : Prop := executiveChairOrViceChair ∧ municipalOfficerPensionParticipant

/-- V-6.1, s. 296.8. Discretion by order or bylaw and minimum immediately preceding tenure. -/
def transitionAllowanceAuthorized (orderOrBylaw personCeasesCouncilMembership : Prop) (immediatelyPrecedingMonths : Nat) : Prop := orderOrBylaw ∧ personCeasesCouncilMembership ∧ 24 ≤ immediatelyPrecedingMonths

/-- V-6.1, s. 297. Appointment and ratification. -/
def departmentHeadAppointmentEffective (executiveCommitteeAppointed councilRatified : Prop) : Prop := executiveCommitteeAppointed ∧ councilRatified

/-- V-6.1, s. 298. Thirty-day vacancy appointment for secretary, director general and treasurer. -/
def officerVacancyFilledTimely (listedOffice filledByCouncil : Prop) (elapsedDays : Nat) : Prop := listedOffice ∧ filledByCouncil ∧ elapsedDays ≤ 30

/-- V-6.1, s. 299. Pre-duty oath for covered officer. -/
def oathRequiredBeforeDuties (officer labourCodeEmployee : Prop) : Prop := officer ∧ ¬ labourCodeEmployee

/-- V-6.1, s. 300. Protection against setting aside on sole office-title ground. -/
def officialActProtectedAgainstTitleChallenge (occurredInOfficialCapacity illegalOfficeHoldingOnlyGround : Prop) : Prop := occurredInOfficialCapacity ∧ illegalOfficeHoldingOnlyGround

/-- V-6.1, s. 301. Regional responsibility for official acts or resulting damage from refusal/negligence. -/
def regionalOfficerLiabilityGround (officialAct damageFromRefusalOrNegligenceInDuties : Prop) : Prop := officialAct ∨ damageFromRefusalOrNegligenceInDuties

/-- V-6.1, s. 302. Fund or pension plan authority subject to R-15.1. -/
def committeeOfficerPensionFundAuthority (coveredBeneficiary reliefOrRetirementFundOrPensionPlan supplementalPensionLawCompliant : Prop) : Prop := coveredBeneficiary ∧ reliefOrRetirementFundOrPensionPlan ∧ supplementalPensionLawCompliant

/-- V-6.1, s. 302.1. Delegated expenditure scope and current fiscal period limit. -/
def officerMayAuthorizeDelegatedExpenditure (qualifiedOfficer validDelegation coversExpenditure fiscalPeriodCommitmentOnly : Prop) : Prop := qualifiedOfficer ∧ validDelegation ∧ coversExpenditure ∧ fiscalPeriodCommitmentOnly

/-- V-6.1, s. 302.2. Secretary award gate. -/
def secretaryMayAwardDelegatedProjectContract (validDelegation councilOrderedProject sufficientFunds : Prop) : Prop := validDelegation ∧ councilOrderedProject ∧ sufficientFunds

end QuebecLaw.NorthernVillages.Provisions325To360
