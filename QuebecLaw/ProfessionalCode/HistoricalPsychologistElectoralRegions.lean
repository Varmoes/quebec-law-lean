namespace QuebecLaw.ProfessionalCode.HistoricalPsychologistElectoralRegions

/-- Independently verify the historical archive and the replacement cutoff 2014-01-30. -/
structure VerifiedHistoricalApplicability where
  relevantDate : Nat
  archivedVersionApplies : Prop
  versionEvidence : archivedVersionApplies
  verifiedSavingsApplies : Prop
  temporalEvidence : relevantDate < 20140130 ∨ verifiedSavingsApplies

inductive ElectoralRegion where
  | basSaintLaurentGaspesieCoteNord
  | saguenayLacSaintJean
  | quebecChaudiereAppalaches
  | mauricieCentreDuQuebec
  | estrie
  | monteregie
  | montrealLaval
  | laurentidesLanaudiere
  | outaouaisAbitibiTemiscamingueNordDuQuebec

/-- Section 1. Exact nine-region seat counts. -/
def directorSeats (_ : VerifiedHistoricalApplicability) (region : ElectoralRegion) : Nat :=
  match region with
  | .basSaintLaurentGaspesieCoteNord => 1
  | .saguenayLacSaintJean => 1
  | .quebecChaudiereAppalaches => 3
  | .mauricieCentreDuQuebec => 1
  | .estrie => 1
  | .monteregie => 1
  | .montrealLaval => 10
  | .laurentidesLanaudiere => 1
  | .outaouaisAbitibiTemiscamingueNordDuQuebec => 1

/-- Section 2. Exact grouping of administrative region identifiers under D-11, r. 1. -/
def administrativeRegions (_ : VerifiedHistoricalApplicability) (region : ElectoralRegion) : List Nat :=
  match region with
  | .basSaintLaurentGaspesieCoteNord => [1, 9, 11]
  | .saguenayLacSaintJean => [2]
  | .quebecChaudiereAppalaches => [3, 12]
  | .mauricieCentreDuQuebec => [4, 17]
  | .estrie => [5]
  | .monteregie => [16]
  | .montrealLaval => [6, 13]
  | .laurentidesLanaudiere => [14, 15]
  | .outaouaisAbitibiTemiscamingueNordDuQuebec => [7, 8, 10]

/-- Section 3. Continued representation of original region by a director elected before March 18, 1999, until the term expires. -/
def incumbentRepresentationalTransitionApplies
    (_ : VerifiedHistoricalApplicability) (electedBefore19990318 termNotExpired : Prop) : Prop
    :=
  electedBefore19990318 ∧ termNotExpired

/-- Section 4. Replacement of prior R.R.Q., 1981, c. C-26, r. 155. -/
def formerElectoralRegulationReplaced
    (_ : VerifiedHistoricalApplicability) (isRRQ1981C26Regulation155 : Prop) : Prop :=
  isRRQ1981C26Regulation155

end QuebecLaw.ProfessionalCode.HistoricalPsychologistElectoralRegions
