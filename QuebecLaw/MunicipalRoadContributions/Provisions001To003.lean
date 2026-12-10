namespace QuebecLaw.MunicipalRoadContributions.Provisions001To003

/-- C-66, s. 1. Event dates are validated YYYYMMDD keys. -/
def HistoricalMunicipalRoadContributionConditions
    (historicalApplicabilityVerified authorizedByMunicipalBylaw constructionOutsideTerritory
      generalFunds loan governmentApproved ministerRecommended
      loanFormalitiesSatisfied : Prop) (eventDate : Nat) : Prop :=
  historicalApplicabilityVerified ∧ eventDate < 19961223 ∧ authorizedByMunicipalBylaw ∧
    constructionOutsideTerritory ∧ (generalFunds ∨ loan) ∧ governmentApproved ∧
    ministerRecommended ∧ (loan → loanFormalitiesSatisfied)

end QuebecLaw.MunicipalRoadContributions.Provisions001To003
