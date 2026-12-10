namespace QuebecLaw.EeyouIstcheeJamesBay.Provisions079To102

/-- G-1.04, s. 88. Regional Government succession subject to §§89–90. -/
def generalMunicipalSuccessionApplies (municipaliteDeBaieJamesMatter section89Or90Exception : Prop) : Prop :=
  municipaliteDeBaieJamesMatter ∧ ¬ section89Or90Exception

/-- G-1.04, s. 89. Three transferred asset classes. -/
def municipalAssetsTransferToRegionalAdministration (regionalDevelopmentFund cldFund unexpendedRuralityAllocation : Prop) : Prop :=
  regionalDevelopmentFund ∨ cldFund ∨ unexpendedRuralityAllocation

/-- G-1.04, s. 90. Successor to listed agreement and former regional conference rights, obligations and charges. -/
def regionalAdministrationSuccessionApplies (listedAgreement coveredFormerRegionalConferenceMatter : Prop) : Prop :=
  listedAgreement ∨ coveredFormerRegionalConferenceMatter

/-- G-1.04, s. 91. Default substitution for former municipality. -/
def substituteFormerAuthorityName (formerBaieJamesReference contextIndicatesOtherwise section89Or90Exception : Prop) : Prop :=
  formerBaieJamesReference ∧ ¬ contextIndicatesOtherwise ∧ ¬ section89Or90Exception

/-- §91. Default substitution of Cree Nation Government for Cree Regional Authority. -/
def substituteFormerCreeAuthorityName
    (formerCreeRegionalAuthorityReference contextIndicatesOtherwise section89Or90Exception : Prop) :
    Prop :=
  formerCreeRegionalAuthorityReference ∧ ¬ contextIndicatesOtherwise ∧ ¬ section89Or90Exception

/-- G-1.04, s. 92. Guarded five-year maintenance and support duty based on July 24, 2012. -/
def historicalLocalServiceAndSupportDutyComplies (withinFirstFiveYears preserved2012Services equivalent2012Support : Prop) : Prop :=
  withinFirstFiveYears → preserved2012Services ∧ equivalent2012Support

/-- G-1.04, s. 93. Covered employment transfer protections. -/
def employeeSuccessionProtectionsComply (coveredEmployee noSalaryReduction seniorityAndBenefitsRetained noSolelyConstitutionalDismissalOrLayoff : Prop) : Prop :=
  coveredEmployee → noSalaryReduction ∧ seniorityAndBenefitsRetained ∧ noSolelyConstitutionalDismissalOrLayoff

/-- G-1.04, s. 94. Five-year effectiveness bar for principal office decisions. -/
def historicalMainOfficeDecisionBlocked (mainOfficeLocationDecision beforeFifthAnniversary : Prop) : Prop :=
  mainOfficeLocationDecision ∧ beforeFifthAnniversary

/-- G-1.04, s. 95. Minister designates place of first meeting. -/
def firstCouncilMeetingLocationValid (ministerDeterminedLocation usedDeterminedLocation : Prop) : Prop :=
  ministerDeterminedLocation ∧ usedDeterminedLocation

/-- G-1.04, s. 96. Management-staff nonvoting seat and termination gate. -/
def designatedCouncilMemberStatus (designatedEligibleManagementStaff qualifyingJointAgreementEndedMembership : Prop) : Prop :=
  designatedEligibleManagementStaff ∧ ¬ qualifyingJointAgreementEndedMembership

/-- G-1.04, s. 97. Random draw for first chair and vice-chair source groups. -/
def initialCouncilLeadershipGroupsDeterminedByLot (initialAlternation groupsDeterminedByRandomDraw : Prop) : Prop :=
  initialAlternation → groupsDeterminedByRandomDraw

/-- G-1.04, s. 98. Two seats per group under the temporary rule ending January 1, 2023. -/
def historicalExecutiveSelectionComplies (beforeJanuary2023Cutoff chosenByAndFromOwnGroup : Prop) (firstGroupCount secondGroupCount : Nat) : Prop :=
  beforeJanuary2023Cutoff → chosenByAndFromOwnGroup ∧ firstGroupCount = 2 ∧ secondGroupCount = 2

/-- G-1.04, s. 99. Prior Ministerial approval for each of first five budgets. -/
def historicalFirstBudgetsNeedApproval (firstFiveFiscalYears ministerApprovedBeforeAdoption : Prop) : Prop :=
  firstFiveFiscalYears → ministerApprovedBeforeAdoption

/-- G-1.04, s. 100. Historical election date for Valcanton, Villebois and Radisson. -/
def prescribedHistoricalLocalElectionDate : Nat × Nat × Nat :=
  (2017, 11, 5)

/-- G-1.04, s. 101. Consent and classified conditions for earlier application following publication. -/
def consequentialRegulationRetroactiveApplicationGate (consentFromRelevantGovernment regulationPublished regulationProvidesEarlierApplication dateOnOrAfterJanuary2014 : Prop) : Prop :=
  consentFromRelevantGovernment ∧ regulationPublished ∧ regulationProvidesEarlierApplication ∧ dateOnOrAfterJanuary2014

end QuebecLaw.EeyouIstcheeJamesBay.Provisions079To102
