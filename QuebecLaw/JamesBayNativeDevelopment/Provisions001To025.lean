namespace QuebecLaw.JamesBayNativeDevelopment.Provisions001To025

/-- S-9.1, s. 1: Default application of the A-33.1 meaning of territory. -/
def JamesBayTerritoryUsesCrossReferencedMeaning (contextIndicatesOtherwise : Prop) : Prop :=
  ¬ contextIndicatesOtherwise

/-- S-9.1, s. 2: Statutory corporate name and authorized English designation. -/
def JamesBayDevelopmentCorporationCorporateNames  : String × String :=
  ("Société de développement autochtone de la Baie James", "James Bay Native Development Corporation")

/-- S-9.1, s. 3: The statutory corporation is a subsidiary of the Société de développement de la Baie James, even if D-8.0.1 is inconsistent. -/
def JamesBayDevelopmentSubsidiaryStatusApplies (isStatutoryCorporation : Prop) : Prop :=
  isStatutoryCorporation

/-- S-9.1, s. 4: The parent statute governs the subsidiary except when inconsistent with this Act. -/
def JamesBayDevelopmentParentActRuleApplies (parentActRuleInconsistent : Prop) : Prop :=
  ¬ parentActRuleInconsistent

/-- S-9.1, s. 5: Transfer to a place in Québec subject to applicable law. -/
def JamesBayDevelopmentHeadOfficeTransferPermitted (newOfficeInQuebec compliantWithLaw : Prop) : Prop :=
  newOfficeInQuebec ∧ compliantWithLaw

/-- S-9.1, s. 6: One statutory object is investment to promote Cree economic development. -/
def JamesBayDevelopmentInvestmentWithinObjects (promotesCreeEconomicDevelopment : Prop) : Prop :=
  promotesCreeEconomicDevelopment

/-- S-9.1, s. 7: Assessment duty for opportunities, projects and activities of the stated kind with direct benefit. -/
def JamesBayDevelopmentOpportunityAssessmentRequired (withinListedOrSimilarFields directlyBenefitsJamesBayCree : Prop) : Prop :=
  withinListedOrSimilarFields ∧ directlyBenefitsJamesBayCree

/-- S-9.1, s. 8: Alternative statutory routes to identifying a Cree undertaking. -/
def JamesBayDevelopmentCreeUndertaking (majorityMembersCree controlledByCreePerson : Prop) : Prop :=
  majorityMembersCree ∨ controlledByCreePerson

/-- S-9.1, s. 9: Prior written shareholder consent versus unanimous board resolution for other participants. -/
def JamesBayDevelopmentVentureConsentSatisfied (isSection8Venture priorWrittenConsentOfEachCommonShareholder unanimousDirectorsResolution : Prop) : Prop :=
  (isSection8Venture ∧ priorWrittenConsentOfEachCommonShareholder) ∨ (¬ isSection8Venture ∧ unanimousDirectorsResolution)

/-- S-9.1, s. 10: Purpose and recipient gate for loans, assistance in obtaining funds and guarantees. -/
def JamesBayDevelopmentFinancialAssistanceAvailable (advancesCorporateObjects corporationDeemsPersonAppropriate : Prop) : Prop :=
  advancesCorporateObjects ∧ corporationDeemsPersonAppropriate

/-- S-9.1, s. 11: Authorized capital in dollars computed from the share counts and par values. -/
def JamesBayDevelopmentAuthorizedCapital  : Nat :=
  100 * 10 + 14999 * 1000

/-- S-9.1, s. 12: Class A shares lack voting and participation rights. -/
def JamesBayDevelopmentClassARightsCompliant (voting participating : Prop) : Prop :=
  ¬ voting ∧ ¬ participating

/-- S-9.1, s. 13: 51 percent allotted to the Société de développement de la Baie James and 49 percent to the Cree Nation Government, in that order. -/
def JamesBayDevelopmentCommonShareAllotment  : Nat × Nat :=
  ((51, 49) : Nat × Nat)

/-- S-9.1, s. 14: Whole-block transfer with both required prior authorizations. -/
def JamesBayDevelopmentShareTransferPermitted (entireBlock priorUnanimousBoardResolution priorGovernmentAuthorization : Prop) (percentOfShares : Nat) : Prop :=
  entireBlock ∧ (percentOfShares = 51 ∨ percentOfShares = 49) ∧ priorUnanimousBoardResolution ∧ priorGovernmentAuthorization

/-- S-9.1, s. 15: Scheduled payments from the Consolidated Revenue Fund and share certificates to the Minister of Finance. -/
def JamesBayDevelopmentSchedulePaymentDutySatisfied (paidFromConsolidatedRevenueFund amountsAndDatesMatchSchedule shareCountsMatchSchedule certificatesIssuedToMinister : Prop) : Prop :=
  paidFromConsolidatedRevenueFund ∧ amountsAndDatesMatchSchedule ∧ shareCountsMatchSchedule ∧ certificatesIssuedToMinister

/-- S-9.1, s. 16: Minister may acquire outstanding Class A shares at par with government approval. -/
def JamesBayDevelopmentAdditionalClassAAcquisitionPermitted (governmentApproved notYetAcquiredUnderSection15 atParValue : Prop) : Prop :=
  governmentApproved ∧ notYetAcquiredUnderSection15 ∧ atParValue

/-- S-9.1, s. 17: State-domain status attaches at ministerial acquisition. -/
def JamesBayDevelopmentClassASharesEnterStateDomain (acquiredByMinisterOfFinance : Prop) : Prop :=
  acquiredByMinisterOfFinance

/-- S-9.1, s. 18: Excludes Companies Act sections 159–162 for the Corporation’s Class A shares. -/
def JamesBayDevelopmentClassAExceptions (isCorporationClassAShare : Prop) : Prop :=
  isCorporationClassAShare

/-- S-9.1, s. 19: Appointment, five-year maximum, nonreduction and incompatibility gates for president. -/
def JamesBayDevelopmentPresidentTermAndIndependenceSatisfied (governmentAppointed mandateNotReduced incompatibleBoardSeat : Prop) (termYears : Nat) : Prop :=
  governmentAppointed ∧ mandateNotReduced ∧ ¬ incompatibleBoardSeat ∧ termYears ≤ 5

/-- S-9.1, s. 20: Director remains after expiry until replacement, reappointment or re-election. -/
def JamesBayDevelopmentDirectorHoldsOver (termExpired replaced reappointed reelected : Prop) : Prop :=
  termExpired ∧ ¬ (replaced ∨ reappointed ∨ reelected)

/-- S-9.1, s. 21: Board replacement follows the electing shareholder’s designation. -/
def JamesBayDevelopmentElectedVacancyReplacementAuthorized (electedDirectorOfficeVacant boardAppoints designatedByElectingShareholder : Prop) : Prop :=
  electedDirectorOfficeVacant ∧ boardAppoints ∧ designatedByElectingShareholder

/-- S-9.1, s. 22: Canadian citizenship and Québec domicile required, shareholding optional. -/
def JamesBayDevelopmentDirectorEligibleUnderCitizenshipAndDomicile (canadianCitizen domiciledInQuebec : Prop) : Prop :=
  canadianCitizen ∧ domiciledInQuebec

/-- S-9.1, s. 23: Retention for corporate objects and prohibition on dividends. -/
def JamesBayDevelopmentEarningsDispositionCompliant (retainsEarningsForCorporateObjects paysDividend : Prop) : Prop :=
  retainsEarningsForCorporateObjects ∧ ¬ paysDividend

end QuebecLaw.JamesBayNativeDevelopment.Provisions001To025
