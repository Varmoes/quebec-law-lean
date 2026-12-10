namespace QuebecLaw.GovernmentDepartments.Provisions001To002

inductive Department where
  | executiveCouncil
  | justice
  | internationalRelations
  | cultureAndCommunications
  | finance
  | cybersecurityAndDigitalTechnology
  | naturalResourcesAndWildlife
  | agricultureFisheriesAndFood
  | employmentAndSocialSolidarity
  | healthAndSocialServices
  | municipalAffairsRegionsAndLandOccupancy
  | economyInnovationAndEnergy
  | transport
  | educationRecreationAndSports
  | sustainableDevelopmentEnvironmentAndParks
  | labour
  | publicSecurity
  | immigrationFrancizationAndIntegration
  | familiesSeniorsAndStatusOfWomen
  | tourism
  | higherEducationResearchScienceAndTechnology
  | frenchLanguage
  deriving DecidableEq, Repr

inductive PresidingOffice where
  | primeMinister
  | portfolioMinister (portfolio : Department)
  deriving DecidableEq, Repr

inductive ParagraphDesignation where
  | constituted (department : Department) (expressPresidingOffice : Option PresidingOffice)
  | repealed
  | replaced
  deriving DecidableEq, Repr

private def portfolio (department : Department) : Option ParagraphDesignation :=
  some (.constituted department (some (.portfolioMinister department)))

/-- M-34 s. 1. The presiding office is the office named in the statutory paragraph. -/
def archivedDepartmentParagraph : Nat → Option ParagraphDesignation
  | 1 => some (.constituted .executiveCouncil (some .primeMinister))
  | 2 => portfolio .justice
  | 3 => portfolio .internationalRelations
  | 4 => portfolio .cultureAndCommunications
  | 5 => portfolio .finance
  | 6 => some (.constituted .cybersecurityAndDigitalTechnology none)
  | 7 => portfolio .naturalResourcesAndWildlife
  | 8 => some .replaced
  | 9 => portfolio .agricultureFisheriesAndFood
  | 11 => portfolio .employmentAndSocialSolidarity
  | 12 => portfolio .healthAndSocialServices
  | 13 => portfolio .municipalAffairsRegionsAndLandOccupancy
  | 15 => portfolio .economyInnovationAndEnergy
  | 16 => portfolio .transport
  | 17 => portfolio .educationRecreationAndSports
  | 22 => portfolio .sustainableDevelopmentEnvironmentAndParks
  | 25 => portfolio .labour
  | 29 => portfolio .publicSecurity
  | 32 => portfolio .immigrationFrancizationAndIntegration
  | 33 => portfolio .familiesSeniorsAndStatusOfWomen
  | 37 => portfolio .tourism
  | 38 => portfolio .higherEducationResearchScienceAndTechnology
  | 39 => portfolio .frenchLanguage
  | 10 | 14 | 18 | 19 | 20 | 21 | 23 | 24 | 26 | 27 | 28 | 30 | 31 | 34 | 35 | 36 =>
      some .repealed
  | _ => none

/-- Department constitution as stated in the archived paragraph; later office designations
    and machinery-of-government changes require their own sources. -/
def departmentConstitutedUnderParagraph (paragraph : Nat) (department : Department)
    (expressPresidingOffice : Option PresidingOffice)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧
    archivedDepartmentParagraph paragraph = some (.constituted department expressPresidingOffice)

end QuebecLaw.GovernmentDepartments.Provisions001To002
