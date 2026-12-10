namespace QuebecLaw.MunicipalRemuneration.Provisions001To036


/-- Section 1. Applicability excludes named village categories and municipalities with non-elected councils. -/
def actAppliesToMunicipality
    (northernVillage creeOrNaskapiVillage councilElectedByCitizens : Prop) : Prop :=
  ¬ northernVillage ∧ ¬ creeOrNaskapiVillage ∧ councilElectedByCitizens

/-- Section 2. Two-thirds of council members must approve including mayor or warden's affirmative vote. Separate retroactivity floor and mandatary classification. -/
def remunerationBylawVoteGate
    (mayorOrWardenVotesInFavor : Prop) (inFavor councilMembers : Nat) : Prop :=
  mayorOrWardenVotesInFavor ∧ 0 < councilMembers ∧ inFavor ≤ councilMembers ∧ 2 * councilMembers ≤ 3 * inFavor

/-- Section 3. Remuneration may use a listed time basis, qualifying attendance, or a combination. -/
def authorizedPaymentMethod
    (annual monthly weekly qualifyingAttendance : Prop) : Prop :=
  annual ∨ monthly ∨ weekly ∨ qualifyingAttendance

/-- Section 5. A by-law may provide upward fiscal-year adjustments starting with the next fiscal year. -/
def upwardAdjustmentFiscalYearGate
    (bylawProvidesForAdjustment : Prop) (inForceFiscalYear assessedFiscalYear : Nat) : Prop :=
  bylawProvidesForAdjustment ∧ inForceFiscalYear < assessedFiscalYear

/-- Section 6. Optional by-law trigger for acting mayor/warden top-up from threshold to end of replacement. Separate same-period remuneration relationship. -/
def actingRemunerationTopUpGate
    (bylawProvides actingAsReplacement : Prop) (consecutiveDays threshold : Nat) : Prop :=
  bylawProvides ∧ actingAsReplacement ∧ threshold ≤ consecutiveDays

/-- Section 7. Regular sitting after tabling and public notice. -/
def regularSittingAdoptionGate
    (regularSitting draftPreviouslyTabled noticePreviouslyPublished : Prop) : Prop :=
  regularSitting ∧ draftPreviouslyTabled ∧ noticePreviouslyPublished

/-- Section 8. Draft tabling by authorized party with proposed remuneration and conditional particulars. Subparagraph 1 repealed. -/
def draftTablingGate
    (councilSitting moverOfNoticeOrExecutiveCommittee statesPay adjustmentApplies statesAdjustment retroactivityApplies statesRetroactivity actingPayApplies statesActingPay : Prop) : Prop :=
  councilSitting ∧ moverOfNoticeOrExecutiveCommittee ∧ statesPay ∧ (adjustmentApplies → statesAdjustment) ∧ (retroactivityApplies → statesRetroactivity) ∧ (actingPayApplies → statesActingPay)

/-- Section 9. Notice after tabling at least 21 days before adoption sitting; RCM newspaper publication in addition to posting. -/
def remunerationNoticeTimingAndPublication
    (tabledFirst applicableLocalPublication rcMunicipality newspaper : Prop) (daysBeforeSitting : Nat) : Prop :=
  tabledFirst ∧ applicableLocalPublication ∧ 21 ≤ daysBeforeSitting ∧ (rcMunicipality → newspaper)

/-- Section 10. Any breach of adoption, tabling or notice provisions nullifies by-law. -/
def nullityFromProcedureBreach
    (breach7 breach8 breach9 : Prop) : Prop :=
  breach7 ∨ breach8 ∨ breach9

/-- Section 11. Statement in financial report and website publication, including RCM fallback when a local municipality lacks a site. -/
def reportAndWebsiteDisclosureGate
    (remunerationBylawsInForce financeReportIncludesData localWebsite postsOnMunicipalSite postsOnRcmSite : Prop) : Prop :=
  remunerationBylawsInForce → financeReportIncludesData ∧ (localWebsite → postsOnMunicipalSite) ∧ (¬ localWebsite → postsOnRcmSite)

/-- Section 19. One-half of remuneration capped at annual amount. Separate 2026 ceiling and nearest-dollar indexation arithmetic. -/
def expenseAllowanceExactRelation
    (remuneration cap allowance : Nat) : Prop :=
  2 * allowance = min remuneration (2 * cap)

/-- Section 19.1. Aggregate allowance cap and excess reduction from external bodies. Separate exact proportional deduction relation. -/
def externalAllowanceReductionRequired
    (municipal external cap : Nat) : Prop :=
  cap < municipal + external

/-- Section 24. Payment terms by council resolution or authorized committee; statutory priority over Municipal Code article 124. -/
def paymentTermsAuthorityGate
    (setByCouncilResolution executiveOrAdministrativeCommittee validCouncilDelegation : Prop) : Prop :=
  setByCouncilResolution ∨ (executiveOrAdministrativeCommittee ∧ validCouncilDelegation)

/-- Section 25. Ordinary prior approval and amount cap, with authorization exemptions for covered officeholders and designated substitutes. -/
def chargeableExpenseGate
    (mayorOrWardenInDuties substituteDesignatedForUnableMayorOrWarden councilPriorAuthorization : Prop) (expense authorizedMaximum : Nat) : Prop :=
  mayorOrWardenInDuties ∨ substituteDesignatedForUnableMayorOrWarden ∨ (councilPriorAuthorization ∧ expense ≤ authorizedMaximum)

/-- Section 2. If the by-law has retroactive effect, January 1 of the entry-into-force year
    is the earliest permitted date. -/
def eligibleRetroactivityStart (startDate january1OfEntryYear entryDate : Nat) : Prop :=
  january1OfEntryYear ≤ startDate ∧ startDate ≤ entryDate

/-- Section 2. Municipal mandatary category. -/
def isMunicipalMandatary (declaredByLaw boardMajorityFromCouncil budgetAdoptedByCouncil : Prop) :
    Prop :=
  declaredByLaw ∨ (boardMajorityFromCouncil ∧ budgetAdoptedByCouncil)

/-- Section 6. During the qualifying remainder, the top-up brings total pay to
    the mayor's or warden's remuneration for the same period. -/
def actingPeriodPayRelation (ordinaryActingPay topUp incumbentPay : Nat) : Prop :=
  ordinaryActingPay + topUp = incumbentPay

/-- Section 19. Archived cap for 2026, in dollars. -/
def expenseAllowanceCap2026 : Nat := 20769

/-- Section 19. Arithmetic for adjustment by the ratio of validated annual
    CPI averages, rounding a half-dollar upward. -/
def annualCapIndexationRelation (oldDollarCap priorCpi latestCpi newDollarCap : Nat) : Prop :=
  0 < priorCpi ∧ newDollarCap = (2 * oldDollarCap * latestCpi + priorCpi) / (2 * priorCpi)

/-- Section 19.1. Exact proportional reduction for one external payer, with rounding external. -/
def externalAllowanceProportionalDeduction
    (municipal totalExternal individualExternal cap deduction : Nat) : Prop :=
  0 < totalExternal ∧ individualExternal ≤ totalExternal ∧
    deduction * totalExternal = individualExternal * (municipal + totalExternal - cap)

end QuebecLaw.MunicipalRemuneration.Provisions001To036
