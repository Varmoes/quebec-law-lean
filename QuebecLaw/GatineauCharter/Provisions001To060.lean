namespace QuebecLaw.GatineauCharter.Provisions001To060

def predecessorMunicipalities : List String :=
  ["Ville d’Aylmer", "Ville de Buckingham", "Ville de Gatineau", "Ville de Hull",
   "Ville de Masson-Angers"]

/-- Section 1. Charter constitutes the named city. -/
def isConstitutedCityName
    (name : String) : Prop :=
  name = "Ville de Gatineau"

/-- Section 2. The constituted city is a legal person. -/
def hasMunicipalLegalPersonality
    (isConstitutedCity : Prop) : Prop :=
  isConstitutedCity

/-- Section 3. Schedule A determines city territory. -/
def withinCharterTerritory
    (withinScheduleABoundary : Prop) : Prop :=
  withinScheduleABoundary

/-- Section 4. General Cities and Towns Act applies subject to charter or authorized order provisions. -/
def citiesAndTownsActDefault
    (cityMatter conflictingCharterOrSection9Order : Prop) : Prop :=
  cityMatter ∧ ¬ conflictingCharterOrSection9Order

/-- Section 5. Lists the urban community and five municipal predecessors, with 31 December 2001 as the reference date for municipalities. -/
def citySucceedsToPredecessor
    (predecessorName : String) (referenceDate : Nat) : Prop :=
  predecessorName = "Communauté urbaine de l’Outaouais" ∨ (predecessorName ∈ predecessorMunicipalities ∧ referenceDate = 20011231)

/-- Section 6. Compatible legacy acts continue in original territory until object attained, replacement or repeal. -/
def predecessorActContinues
    (coveredPredecessorAct sameTerritory charterAndOrdersConsistent objectAttained replaced repealed : Prop) : Prop :=
  coveredPredecessorAct ∧ sameTerritory ∧ charterAndOrdersConsistent ∧ ¬ objectAttained ∧ ¬ replaced ∧ ¬ repealed

/-- Section 7. Staff hired by cutoff are protected against dismissal or layoff solely due to constitution. -/
def mergerAloneCannotGroundDismissal
    (coveredStaff : Prop) (employmentStart : Nat) : Prop :=
  coveredStaff ∧ employmentStart ≤ 20001115

/-- Section 8. Default territorial financing rule for covered municipal debt, subject to section 8.6. The archived text includes a nested repealed paragraph. -/
def legacyDebtTerritorialFinancing
    (coveredDebt splitFinancingUnder8_6 : Prop) : Prop :=
  coveredDebt ∧ ¬ splitFinancingUnder8_6

/-- Section 8.1. Exclusive management board agreement terminates and board dissolves on 31 December 2001. -/
def exclusiveBoardAgreementEnded
    (establishesManagementBoard onlySection5Municipalities : Prop) (endDate : Nat) : Prop :=
  establishesManagementBoard ∧ onlySection5Municipalities ∧ endDate = 20011231

/-- Section 8.2. City succeeds to dissolved board rights, obligations and charges. -/
def boardSuccessorGate
    (dissolvedBoardUnder8_1 : Prop) : Prop :=
  dissolvedBoardUnder8_1

/-- Section 8.3. City may request alternative termination date for mixed management board agreement. -/
def mixedBoardTerminationRequest
    (establishesBoard includesSection5Municipality includesOtherMunicipality : Prop) : Prop :=
  establishesBoard ∧ includesSection5Municipality ∧ includesOtherMunicipality

/-- Section 8.4. Distinct termination dates for exclusive and mixed non-board agreements, with municipal-court exception for mixed agreements. -/
def nonboardAgreementTermination
    (otherMode exclusivelySection5 mixedWithOther courtAgreementException : Prop) (endDate : Nat) : Prop :=
  otherMode ∧ ((exclusivelySection5 ∧ endDate = 20011231) ∨ (mixedWithOther ∧ ¬ courtAgreementException ∧ endDate = 20021231))

/-- Section 8.5. Qualifying industrial immovable proceeds must discharge covered engagements. -/
def industrialProceedsMustDischargeCommitments
    (qualifyingNetProceedsOrAlienation predecessorCommitmentRegardingProperty : Prop) : Prop :=
  qualifyingNetProceedsOrAlienation ∧ predecessorCommitmentRegardingProperty

/-- Section 8.6. Authority to split covered debt financing between predecessor territory and entire city, excluding deemed and specified 2001 expenditures. -/
def legacyDebtSplitFinancingGate
    (coveredDebt cityProvidesForSplit deemedExpenditure excluded2001Class : Prop) : Prop :=
  coveredDebt ∧ cityProvidesForSplit ∧ ¬ deemedExpenditure ∧ ¬ excluded2001Class

/-- Section 9. Government special-rule orders under section 9 must predate 4 November 2001. -/
def specialRulesOrderDateGate
    (madeDate : Nat) : Prop :=
  madeDate < 20011104

/-- Section 10. Publication or an indicated subsequent date governs commencement of name-related order. -/
def nameOrderEffectiveDate
    (published effective : Nat) (laterSpecified : Option Nat) : Prop :=
  effective = max published (laterSpecified.getD published)

/-- Section 26. City council can establish an arts council by by-law. -/
def artsCouncilEstablishmentGate
    (establishedByCityCouncil throughBylaw : Prop) : Prop :=
  establishedByCityCouncil ∧ throughBylaw

/-- Section 27. Grant recommendation limb covers qualifying recipients/events within funds. -/
def artsGrantRecommendationGate
    (eligibleArtisticOrCulturalBeneficiary withinAvailableFunds : Prop) : Prop :=
  eligibleArtisticOrCulturalBeneficiary ∧ withinAvailableFunds

/-- Section 28. Establishing by-law addresses membership, appointment and governance particulars. -/
def artsCouncilBylawContents
    (memberCount qualifications terms appointmentReplacement managementOperations meetingProcedure : Prop) : Prop :=
  memberCount ∧ qualifications ∧ terms ∧ appointmentReplacement ∧ managementOperations ∧ meetingProcedure

/-- Section 29. Citizenship, city domicile and city appointment. -/
def artsCouncilMemberEligibility
    (canadianCitizen cityDomicile appointedByCityCouncil : Prop) : Prop :=
  canadianCitizen ∧ cityDomicile ∧ appointedByCityCouncil

/-- Section 30. Member expenses reimbursable if authorized and incurred in functions. -/
def artsMemberReimbursementEntitlement
    (authorizedByArtsCouncil incurredInFunctions : Prop) : Prop :=
  authorizedByArtsCouncil ∧ incurredInFunctions

/-- Section 31. City treasurer or designated assistant holds arts council treasury office. -/
def artsTreasurerAppointment
    (cityTreasurer assistantDesignatedByTreasurer : Prop) : Prop :=
  cityTreasurer ∨ assistantDesignatedByTreasurer

/-- Section 32. Aligned fiscal year, city auditor and report to city within 120 days of fiscal year-end. -/
def artsAuditReportTimely
    (fiscalYearsCoincide cityAuditorAudited reportsToCity : Prop) (elapsedDays : Nat) : Prop :=
  fiscalYearsCoincide ∧ cityAuditorAudited ∧ reportsToCity ∧ elapsedDays ≤ 120

/-- Section 33. Arts council treasurer has custody of special fund. -/
def artsFundCustody
    (isArtsCouncilTreasurer : Prop) : Prop :=
  isArtsCouncilTreasurer

/-- Section 34. Three sources constituting the fund. -/
def artsFundSource
    (giftLegacyOrGrant annualCityBudgetVote unusedAnnualAllocation : Prop) : Prop :=
  giftLegacyOrGrant ∨ annualCityBudgetVote ∨ unusedAnnualAllocation

/-- Section 35. Fund is restricted to grants recommended by arts council and council administration costs. -/
def artsFundPermittedUse
    (recommendedGrant artsCouncilAdministrativeCosts : Prop) : Prop :=
  recommendedGrant ∨ artsCouncilAdministrativeCosts

/-- Section 36. In-radius municipality opts in through transmitted in-force resolution. -/
def artsJurisdictionOverOtherMunicipality
    (within50KmInWholeOrPart resolutionTransmitted resolutionInForce : Prop) : Prop :=
  within50KmInWholeOrPart ∧ resolutionTransmitted ∧ resolutionInForce

/-- Section 37. City fixes annual contribution, its timing and terms for a participating municipality. -/
def artsContributionTermsMustBeSet
    (withinArtsCouncilJurisdiction : Prop) : Prop :=
  withinArtsCouncilJurisdiction

/-- Section 38. Participating municipality must pay the annual fixed contribution into fund. -/
def participatingMunicipalityMustPayContribution
    (withinArtsCouncilJurisdiction contributionFixedUnder37 : Prop) : Prop :=
  withinArtsCouncilJurisdiction ∧ contributionFixedUnder37

/-- Section 39. City territory for arts council chapter includes participating municipal territories. -/
def artsChapterExtendedTerritory
    (withinOriginalCityTerritory withinParticipatingMunicipality : Prop) : Prop :=
  withinOriginalCityTerritory ∨ withinParticipatingMunicipality

/-- Section 39.1. Statute formally establishes named Office. -/
def publicParticipationOfficeName
    (name : String) : Prop :=
  name = "Office de participation publique de Gatineau"

/-- Section 39.2. Special public consultation competence and two-thirds of votes cast for president designation. -/
def officePresidentDesignationGate
    (specialCompetence : Prop) (inFavor votesCast : Nat) : Prop :=
  specialCompetence ∧ 0 < votesCast ∧ inFavor ≤ votesCast ∧ 2 * votesCast ≤ 3 * inFavor

/-- Section 39.3. Additional commissioner requires presidential request, competence and two-thirds resolution fixing period. -/
def officeAdditionalCommissionerGate
    (presidentRequests specialCompetence periodFixedInResolution : Prop) (inFavor votesCast : Nat) : Prop :=
  presidentRequests ∧ specialCompetence ∧ periodFixedInResolution ∧ 0 < votesCast ∧ inFavor ≤ votesCast ∧ 2 * votesCast ≤ 3 * inFavor

/-- Section 39.4. Office must adopt commissioner code and obtain council approval. -/
def officeEthicsCodeGate
    (adoptedByOffice applicableToCommissioners approvedByCityCouncil : Prop) : Prop :=
  adoptedByOffice ∧ applicableToCommissioners ∧ approvedByCityCouncil

/-- Section 39.5. Councillors barred from both roles; city officers/employees barred from commissioner roles. -/
def officeDisqualification
    (cityCouncillor cityOfficerOrEmployee : Prop) (isCommissionerRole : Bool) : Prop :=
  cityCouncillor ∨ (isCommissionerRole = true ∧ cityOfficerOrEmployee)

/-- Section 39.6. President and commissioner expense reimbursement gate. -/
def officeExpenseReimbursement
    (presidentOrCommissioner officeAuthorized incurredInFunctions : Prop) : Prop :=
  presidentOrCommissioner ∧ officeAuthorized ∧ incurredInFunctions

/-- Section 39.7. City treasurer or designated assistant also serves Office. -/
def officeTreasurerRole
    (cityTreasurer designatedAssistant : Prop) : Prop :=
  cityTreasurer ∨ designatedAssistant

/-- Section 39.8. Aligned fiscal year and city auditor's report to council within 120 days of year-end. -/
def officeAuditReportTimely
    (fiscalYearsCoincide cityAuditorAudited reportsToCouncil : Prop) (elapsedDays : Nat) : Prop :=
  fiscalYearsCoincide ∧ cityAuditorAudited ∧ reportsToCouncil ∧ elapsedDays ≤ 120

/-- Section 39.9. Council must make sums necessary for Office functions available. -/
def officeFundingDuty
    (neededForOfficeFunctions : Prop) : Prop :=
  neededForOfficeFunctions

/-- Section 39.10. Five consultation and participation functions of Office. -/
def officeConsultationFunction
    (proposesConsultationRules planningBylawConsultation participationPolicyDraftConsultation requestedDesignatedActivity participationPolicyMeasure : Prop) : Prop :=
  proposesConsultationRules ∨ planningBylawConsultation ∨ participationPolicyDraftConsultation ∨ requestedDesignatedActivity ∨ participationPolicyMeasure

/-- Section 39.11. Office consultation replaces applicable statutory consultation where conducted by Office. -/
def officeConsultationSubstitution
    (officeHoldsConsultation providedForByAnAct : Prop) : Prop :=
  officeHoldsConsultation ∧ providedForByAnAct

/-- Section 39.12. Office reports on request and at least annually. -/
def officeActivityReportDue
    (councilRequests : Prop) (yearsSinceLastReport : Nat) : Prop :=
  councilRequests ∨ 1 ≤ yearsSinceLastReport

/-- Section 39.13. City may apply C-19 pension/insurance provisions for specified Office persons. -/
def officePensionInsuranceGate
    (presidentCommissionerOrEmployee cityCouncilUsesSection464 : Prop) : Prop :=
  presidentCommissionerOrEmployee ∧ cityCouncilUsesSection464

/-- Section 40. Local municipal powers and duties subject to charter and orders. -/
def ordinaryCityAuthority
    (localMunicipalMatter charterOrSection9OrderException : Prop) : Prop :=
  localMunicipalMatter ∧ ¬ charterOrSection9OrderException

/-- Section 41. Special charter subjects enumerated from land-use planning through municipal court, only to extent conferred. -/
def charterSpecialFieldGate
    (fieldNumber : Nat) (withinCharterOrOrderScope : Prop) : Prop :=
  1 ≤ fieldNumber ∧ fieldNumber ≤ 8 ∧ withinCharterOrOrderScope


end QuebecLaw.GatineauCharter.Provisions001To060
