namespace QuebecLaw.HydroQuebec.Provisions045To088

/-- H-5, s. 7.14. -/
def humanResourcesCommitteeCoreDutiesSatisfied
    (verifiedEditionApplicability : Prop) (policiesEstablished profileProposed evaluationCriteriaProposed : Prop) : Prop :=
  verifiedEditionApplicability ∧ (policiesEstablished ∧ profileProposed ∧ evaluationCriteriaProposed)

/-- H-5, s. 9. -/
def boardCompensationSourceCompliant (verifiedEditionApplicability : Prop) (governmentSetTerms paidFromCompanyRevenues : Prop) : Prop :=
  verifiedEditionApplicability ∧ (governmentSetTerms ∧ paidFromCompanyRevenues)

/-- H-5, s. 11.1. -/
def headOfficeLocationCompliant (verifiedEditionApplicability : Prop) (withinVilleDeMontreal : Prop) : Prop :=
  verifiedEditionApplicability ∧ (withinVilleDeMontreal)

/-- H-5, s. 11.2.1. -/
def remoteBoardParticipationPermitted
    (verifiedEditionApplicability : Prop) (allMembersAgreed allParticipantsCanCommunicateOrally : Prop) : Prop :=
  verifiedEditionApplicability ∧ (allMembersAgreed ∧ allParticipantsCanCommunicateOrally)

/-- H-5, s. 11.3. -/
def boardRecordAuthentic
    (verifiedEditionApplicability : Prop) (boardApprovedOriginal certifiedCopyOrExtractByAuthorizedOfficer : Prop) : Prop :=
  verifiedEditionApplicability ∧ (boardApprovedOriginal ∨ certifiedCopyOrExtractByAuthorizedOfficer)

/-- H-5, s. 11.5. -/
def ordinaryByLawEffective
    (verifiedEditionApplicability : Prop) (outsideCompaniesActException governmentApproved reachedApprovalOrLaterSpecifiedDate : Prop) : Prop :=
  verifiedEditionApplicability ∧ (outsideCompaniesActException ∧ governmentApproved ∧ reachedApprovalOrLaterSpecifiedDate)

/-- H-5, s. 11.6. -/
def ordinaryExecutiveAppointmentCompliant
    (verifiedEditionApplicability : Prop) (boardRecommended matchesExpertiseAndExperienceProfile : Prop) (years : Nat) : Prop :=
  verifiedEditionApplicability ∧ (boardRecommended ∧ matchesExpertiseAndExperienceProfile ∧ 0 < years ∧ years ≤ 5)

/-- H-5, s. 11.7. -/
def appointmentWithoutBoardRecommendationAvailable
    (verifiedEditionApplicability : Prop) (noRecommendationWithinReasonableTime notifiedBoardMembers : Prop) : Prop :=
  verifiedEditionApplicability ∧ (noRecommendationWithinReasonableTime ∧ notifiedBoardMembers)

/-- H-5, s. 11.8. -/
def executiveProposalDutiesSatisfied
    (verifiedEditionApplicability : Prop) (strategicDirectionsProposed capitalPlanProposed operatingPlanProposed : Prop) : Prop :=
  verifiedEditionApplicability ∧ (strategicDirectionsProposed ∧ capitalPlanProposed ∧ operatingPlanProposed)

/-- H-5, s. 11.9. -/
def boardResourceProvisionDuty (verifiedEditionApplicability : Prop) (boardRequestedAdequateResources : Prop) : Prop :=
  verifiedEditionApplicability ∧ (boardRequestedAdequateResources)

/-- H-5, s. 11.10. -/
def actingExecutiveDesignationAvailable (verifiedEditionApplicability : Prop) (absentOrUnable appointeeCompanyPersonnel : Prop) : Prop :=
  verifiedEditionApplicability ∧ (absentOrUnable ∧ appointeeCompanyPersonnel)

/-- H-5, s. 11.11. -/
def recognizedFrenchExecutiveTitle (verifiedEditionApplicability : Prop) (title : String) : Prop :=
  verifiedEditionApplicability ∧ (title = "président-directeur général" ∨ title = "président et chef de la direction")

/-- H-5, s. 11.12. -/
def strategicPlanPreparationCompliant
    (verifiedEditionApplicability : Prop) (followsGovernmentFormContentTimetable identifiesContextChallenges statesObjectivesAndDirections : Prop) : Prop :=
  verifiedEditionApplicability ∧ (followsGovernmentFormContentTimetable ∧
    identifiesContextChallenges ∧ statesObjectivesAndDirections)

/-- H-5, s. 11.13. -/
def strategicPlanSubmissionAndTablingCompliant
    (verifiedEditionApplicability : Prop) (submittedForGovernmentApproval approvedBeforeMinisterialTabling tabledInNationalAssembly : Prop) : Prop :=
  verifiedEditionApplicability ∧ (submittedForGovernmentApproval ∧ approvedBeforeMinisterialTabling ∧ tabledInNationalAssembly)

/-- H-5, s. 15.1. -/
def ordinaryDividendDeclarationCompliant
    (verifiedEditionApplicability : Prop) (onceThisYear : Prop) (daysSinceFinancialData : Nat) (declared distributableSurplus : Int) : Prop :=
  verifiedEditionApplicability ∧ (onceThisYear ∧ daysSinceFinancialData ≤ 30 ∧ declared ≤ distributableSurplus)

/-- H-5, s. 15.1.1. -/
def generationsFundDividendAllocation
    (verifiedEditionApplicability : Prop) (coveredCompanyPeriod lowSurplusOrBelowCapitalFloor : Prop) (declaredDollars paidIntoFundDollars : Int) (maximumPermittedDeclared : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredCompanyPeriod ∧
    ((650000000 ≤ declaredDollars ∧ paidIntoFundDollars = 650000000) ∨ (declaredDollars < 650000000 ∧ lowSurplusOrBelowCapitalFloor ∧ maximumPermittedDeclared ∧ paidIntoFundDollars = declaredDollars)))

/-- H-5, s. 15.1.2. -/
def additionalFundsInformationTimely
    (verifiedEditionApplicability : Prop) (sentRequiredInformation byApril10AfterGovernmentFiscalYear : Prop) : Prop :=
  verifiedEditionApplicability ∧ (sentRequiredInformation ∧ byApril10AfterGovernmentFiscalYear)

/-- H-5, s. 15.2. -/
def distributableSurplusRelationship (verifiedEditionApplicability : Prop) (netProfit surplus : Int) : Prop :=
  verifiedEditionApplicability ∧ (4 * surplus = 3 * netProfit)

/-- H-5, s. 15.4. -/
def capitalizationRateRelationship (verifiedEditionApplicability : Prop) (equity longTermDebt dividend numerator denominator : Int) : Prop :=
  verifiedEditionApplicability ∧ (denominator ≠ 0 ∧
    numerator * (equity + longTermDebt - dividend) = denominator * (equity - dividend) ∧ equity + longTermDebt - dividend ≠ 0)

/-- H-5, s. 15.5. -/
def longTermDebtCompositionMatches
    (verifiedEditionApplicability : Prop) (qualifyingLiabilities sinkingFunds separateNotesPayable recognizedDebt : Int) (applicableGAAPExchangeRatesUsed : Prop) : Prop :=
  verifiedEditionApplicability ∧ (recognizedDebt = qualifyingLiabilities - sinkingFunds + separateNotesPayable ∧
    applicableGAAPExchangeRatesUsed)

/-- H-5, s. 15.6. -/
def undeclaredSurplusNoLongerDistributable
    (verifiedEditionApplicability : Prop) (section151DeadlineExpired surplusNotDeclared : Prop) : Prop :=
  verifiedEditionApplicability ∧ (section151DeadlineExpired ∧ surplusNotDeclared)

/-- H-5, s. 15.7. -/
def provisionalDividendPaymentWithinCap
    (verifiedEditionApplicability : Prop) (governmentRequested : Prop) (total previousDividend projectedSurplus : Int) : Prop :=
  verifiedEditionApplicability ∧ (governmentRequested ∧ total ≤ min previousDividend projectedSurplus)

/-- H-5, s. 16. -/
def rentOrDuesExemptionApplies (verifiedEditionApplicability : Prop) (governmentRentOrDues classifiedStatutoryException : Prop) : Prop :=
  verifiedEditionApplicability ∧ (governmentRentOrDues ∧ ¬ classifiedStatutoryException)

/-- H-5, s. 16.1. -/
def generationsFundWaterPowerChargeRequired (verifiedEditionApplicability : Prop) (companyExploitsWaterPowerInQuebec : Prop) : Prop :=
  verifiedEditionApplicability ∧ (companyExploitsWaterPowerInQuebec)

/-- H-5, s. 17. -/
def boardMemberGoodFaithProceedingsBar
    (verifiedEditionApplicability : Prop) (boardMember officialActWithinFunctions goodFaith : Prop) : Prop :=
  verifiedEditionApplicability ∧ (boardMember ∧ officialActWithinFunctions ∧ goodFaith)

/-- H-5, s. 18. -/
def summaryAnnulmentAvailable
    (verifiedEditionApplicability : Prop) (courtOfAppealJudge applicationMade contravenesSection17 : Prop) : Prop :=
  verifiedEditionApplicability ∧ (courtOfAppealJudge ∧ applicationMade ∧ contravenesSection17)

/-- H-5, s. 18.1. -/
def thirdPartyCivilDefenseAndIndemnityRequired
    (verifiedEditionApplicability : Prop) (thirdPartyCivilClaim officialAct grossOrSeparablePersonalFault : Prop) : Prop :=
  verifiedEditionApplicability ∧ (thirdPartyCivilClaim ∧ officialAct ∧ ¬ grossOrSeparablePersonalFault)

/-- H-5, s. 18.2. -/
def companyLosingSuitDefenseCostsRequired
    (verifiedEditionApplicability : Prop) (companySuedForOfficialAct companyLostCase courtOrderedCosts : Prop) : Prop :=
  verifiedEditionApplicability ∧ (companySuedForOfficialAct ∧ companyLostCase ∧ courtOrderedCosts)

/-- H-5, s. 19. -/
def outsideBoardMemberConflictDutySatisfied
    (verifiedEditionApplicability : Prop) (nonFullTimeBoardMember conflictingInterest correctWrittenDisclosure abstainedAndWithdrew : Prop) : Prop :=
  verifiedEditionApplicability ∧ ((nonFullTimeBoardMember ∧
    conflictingInterest) → (correctWrittenDisclosure ∧ abstainedAndWithdrew))

/-- H-5, s. 20. -/
def annualFinancialReportsTablingTimely
    (verifiedEditionApplicability : Prop) (daysFromReceiptOrNextSitting : Nat) (tabledBoth : Prop) : Prop :=
  verifiedEditionApplicability ∧ (daysFromReceiptOrNextSitting ≤ 15 ∧ tabledBoth)

/-- H-5, s. 20.1. -/
def committeeReportSummariesIncluded (verifiedEditionApplicability : Prop) (governanceAndEthics audit humanResources : Prop) : Prop :=
  verifiedEditionApplicability ∧ (governanceAndEthics ∧ audit ∧ humanResources)

/-- H-5, s. 20.2. -/
def employeeEthicsCodePublicationDutySatisfied (verifiedEditionApplicability : Prop) (codeMadePublic : Prop) : Prop :=
  verifiedEditionApplicability ∧ (codeMadePublic)

/-- H-5, s. 20.3. -/
def boardGovernanceReportDatesIncluded (verifiedEditionApplicability : Prop) (allAppointmentAndEndDatesIndependenceStatuses : Prop) : Prop :=
  verifiedEditionApplicability ∧ (allAppointmentAndEndDatesIndependenceStatuses)

/-- H-5, s. 20.4. -/
def boardAndLeaderCompensationDisclosed
    (verifiedEditionApplicability : Prop) (eachBoardMembersPayAndBenefits prescribedLeaderDisclosures : Prop) : Prop :=
  verifiedEditionApplicability ∧ (eachBoardMembersPayAndBenefits ∧ prescribedLeaderDisclosures)

end QuebecLaw.HydroQuebec.Provisions045To088
