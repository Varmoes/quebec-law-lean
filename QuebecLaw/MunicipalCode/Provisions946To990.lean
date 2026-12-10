namespace QuebecLaw.MunicipalCode.Provisions946To990

/-- C-27.1 art. 711.13. Municipal council membership is unnecessary for directorship, subject to independent conditions.. -/
def directorEligibleDespiteNonMembership (otherEligibilityConditionsMet : Prop) : Prop :=
  otherEligibilityConditionsMet

/-- C-27.1 art. 711.14. AMF order prerequisites. -/
def amfContributionIncreaseMayBeOrdered
    (amfFindsCapitalInsufficient opportunityToMakeObservations increaseCoversOperatingCosts : Prop)
      : Prop :=
  amfFindsCapitalInsufficient ∧ opportunityToMakeObservations ∧ increaseCoversOperatingCosts

/-- C-27.1 art. 711.15. Municipal financing by loan by-law and ministerial approval.. -/
def insuranceContributionLoanAuthorized (bylawForContribution ministerApproved : Prop) : Prop :=
  bylawForContribution ∧ ministerApproved

/-- C-27.1 art. 711.16. Minimum period and authorization. -/
def insuranceMemberDepartureAllowed (fiveYearsElapsed amfAuthorized : Prop) : Prop :=
  fiveYearsElapsed ∧ amfAuthorized

/-- C-27.1 art. 711.17. Ministerial authorization requirement.. -/
def voluntaryMunicipalInsurerWindingUpAllowed (ministerAuthorized : Prop) : Prop :=
  ministerAuthorized

/-- C-27.1 art. 711.18. Exemption from recognized compensation body membership under Insurers Act section 89.. -/
def municipalInsurerCompensationMembershipExempt (legalPersonCoveredByDivision : Prop) : Prop :=
  legalPersonCoveredByDivision

/-- C-27.1 art. 711.19.1. Scope and exceptions for municipal legal support. -/
def municipalLegalSupportObligationApplies
    (qualifyingCase renouncedInWriting criminalProceeding withdrawn dismissed
      acquittedByFinalJudgment : Prop) : Prop :=
  qualifyingCase ∧ ¬ renouncedInWriting ∧ (criminalProceeding → withdrawn ∨ dismissed ∨
    acquittedByFinalJudgment)

/-- C-27.1 art. 711.19.2. Reimbursement gates and section 312.1 exclusion. -/
def municipalLegalExpenseReimbursementRequired
    (municipalRequest justified enumeratedGround electionAct3121Proceeding : Prop) : Prop :=
  municipalRequest ∧ justified ∧ enumeratedGround ∧ ¬ electionAct3121Proceeding

/-- C-27.1 art. 711.19.3. Two mandatory balancing objectives. -/
def legalExpenseJustificationBalancingComplies
    (reasonableProtectionForDutyRelatedLoss
      weighedProtectionOfMunicipalFundsAgainstExceptionalMisconduct : Prop) : Prop :=
  reasonableProtectionForDutyRelatedLoss ∧ weighedProtectionOfMunicipalFundsAgainstExceptionalMisconduct

/-- C-27.1 art. 711.19.4. Adapted defence applies to contested reimbursement recourse. -/
def adaptedMunicipalDefenceForReimbursementRecourse
    (reimbursementRightContested municipalJudicialRecourseToRecover : Prop) : Prop :=
  reimbursementRightContested ∧ municipalJudicialRecourseToRecover

/-- C-27.1 art. 711.19.5. Municipal payment requirement and exclusions. -/
def thirdPartyDamagesPaymentRequired
    (damagesDueToThirdParty councilMemberFaultInDuties grossIntentionalOrSeparableFault
      unauthorizedAdmissionOrOwnDefenceInProceedings : Prop) : Prop :=
  damagesDueToThirdParty ∧ councilMemberFaultInDuties ∧ ¬ grossIntentionalOrSeparableFault ∧ ¬
    unauthorizedAdmissionOrOwnDefenceInProceedings

/-- C-27.1 art. 711.19.6. Material loss indemnity by-law, application and council decision. -/
def materialLossIndemnityAuthorized
    (qualifyingDutyLoss application indemnityBylawConditionsAndAmountOrFormula
      filingTimeSpecifiedAndRespected councilApprovedPayment : Prop) : Prop :=
  qualifyingDutyLoss ∧ application ∧ indemnityBylawConditionsAndAmountOrFormula ∧
    filingTimeSpecifiedAndRespected ∧ councilApprovedPayment

/-- C-27.1 art. 711.19.7. Office-related condition for specified municipal election sections. -/
def statutoryBenefitConditionOfCouncilOffice
    (coveredTitleBenefit providedOrConsideredDuringCouncilTerm : Prop) : Prop :=
  coveredTitleBenefit ∧ providedOrConsideredDuringCouncilTerm

/-- C-27.1 art. 711.19.8. Priority for the more advantageous benefit under the Title. -/
def statutoryBenefitPrevails
    (coveredAlternativeBenefit statutoryBenefitMoreAdvantageous : Prop) : Prop :=
  coveredAlternativeBenefit ∧ statutoryBenefitMoreAdvantageous

end QuebecLaw.MunicipalCode.Provisions946To990
