namespace QuebecLaw.MunicipalRailwayCrossings.Provisions001To003

/-- A-15, s. 1. Distance from city territory is expressed in metres.
The proposition `eligibleLocalCouncilBylaw` supplies the local-authority and form gates. -/
def MunicipalRailwayCrossingSafeguardingContributionAvailable
    (eligibleLocalCouncilBylaw publicRoadRailwayCrossingAtGrade municipalityHasProtectiveInterest
      expenseSafeguardsApproaches crossingWithinTerritory : Prop)
    (outsideDistanceMetres : Nat) : Prop :=
  eligibleLocalCouncilBylaw ∧ publicRoadRailwayCrossingAtGrade ∧
    municipalityHasProtectiveInterest ∧ expenseSafeguardsApproaches ∧
    (crossingWithinTerritory ∨ outsideDistanceMetres ≤ 8000)

/-- A-15, s. 2. Qualified-voter approval is dispensed with for a covered by-law.
Other applicable municipal by-law requirements still govern. -/
def MunicipalRailwayCrossingBylawOtherFormalitiesSatisfied
    (bylawUnderAct otherApplicableMunicipalFormalitiesSatisfied : Prop) : Prop :=
  bylawUnderAct ∧ otherApplicableMunicipalFormalitiesSatisfied

end QuebecLaw.MunicipalRailwayCrossings.Provisions001To003
