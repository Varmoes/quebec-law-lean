namespace QuebecLaw.MunicipalWorks.Provisions001To008

/-- T-14, s. 1. Applicability of the ordinary by-law and appropriation requirement. -/
def ordinaryWorksBylawRequired (constructionOrImprovement repairOrMaintenance
    montrealOrQuebecCity contractingActException sectionTwoResolutionAvailable : Prop) : Prop :=
  constructionOrImprovement ∧ ¬ repairOrMaintenance ∧ ¬ montrealOrQuebecCity ∧
    ¬ contractingActException ∧ ¬ sectionTwoResolutionAvailable

/-- T-14, s. 2. Appropriation by resolution from verified eligible sources. -/
def worksResolutionFundsSufficient (worksCoveredBySectionOne resolutionAppropriatesSums : Prop)
    (eligibleAmounts : List Nat) (cost : Nat) : Prop :=
  worksCoveredBySectionOne ∧ resolutionAppropriatesSums ∧ cost ≤ eligibleAmounts.sum

/-- T-14, s. 3. Funding route when the ordinary sources are insufficient. -/
def worksBylawFundingSatisfied (sectionTwoSourcesInsufficient localMunicipality
    qualifyingSpecialTax compliantLoan : Prop) : Prop :=
  sectionTwoSourcesInsufficient → (localMunicipality ∧ qualifyingSpecialTax) ∨ compliantLoan

/-- T-14, s. 4. Works and borrowing pursuant to a legally binding health order. -/
def healthBoardOrderWorksException (bindingHealthBoardOrder specifiedWorkDeadline : Prop) : Prop :=
  bindingHealthBoardOrder ∧ specifiedWorkDeadline

/-- T-14, s. 5. Absolute nullity of a contract entered contrary to the Act. -/
def noncompliantWorksContractNull (contractEnteredContraryToAct : Prop) : Prop :=
  contractEnteredContraryToAct

/-- T-14, s. 6. Possible disqualification requires a knowing contravention;
the fine route has no stated knowledge condition in this section. -/
def municipalWorksDisqualificationGround (councilMember knowingly
    coveredWorksActContraryToStatute : Prop) : Prop :=
  councilMember ∧ knowingly ∧ coveredWorksActContraryToStatute

/-- T-14, s. 6. Ceiling in dollars for the municipal fine. -/
def municipalWorksFineWithinStatutoryCeiling (fineInDollars : Nat) : Prop :=
  fineInDollars ≤ 5000

/-- T-14, s. 7. Urgency and government permission are both required. -/
def urgentMunicipalDerogationAuthorized (urgent governmentAllowedDerogation : Prop) : Prop :=
  urgent ∧ governmentAllowedDerogation

end QuebecLaw.MunicipalWorks.Provisions001To008
