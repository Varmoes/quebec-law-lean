import QuebecLaw.AdministrativeJustice.TerritoryAndEnvironmentSchedule

namespace QuebecLaw.AdministrativeJustice.TerritoryAndEnvironmentSchedule

example : divisionJurisdiction .montrealMetropolitanCommunity "159.14" .officer .order 20240327 True True :=
  by simp [divisionJurisdiction, listedSections, commencementConditionMet, authorityAndActMatch]
example : ¬divisionJurisdiction .montrealMetropolitanCommunity "159.14" .officer .order 20240327 False True :=
  by simp [divisionJurisdiction, listedSections, commencementConditionMet, authorityAndActMatch]
example : ¬divisionJurisdiction .nonResidentFarmLand "34"
    .agriculturalLandProtectionCommission .order 20240327 False True :=
  by simp [divisionJurisdiction, listedSections, commencementConditionMet, authorityAndActMatch]
example : ¬divisionJurisdiction .environmentQuality "118.12" .transportMinister .decision 20240327 False True :=
  by simp [divisionJurisdiction, listedSections, commencementConditionMet, authorityAndActMatch]
example : divisionJurisdiction .damSafety "34.2" .other .other 20240327 False True :=
  by simp [divisionJurisdiction, listedSections, commencementConditionMet, authorityAndActMatch]
example : ¬divisionJurisdiction .damSafety "34" .other .other 20240327 False True :=
  by simp [divisionJurisdiction, listedSections, commencementConditionMet, authorityAndActMatch]

example : ¬divisionJurisdiction .damSafety "34.2" .other .other 20020410 False True :=
  by simp [divisionJurisdiction, listedSections, commencementConditionMet]

end QuebecLaw.AdministrativeJustice.TerritoryAndEnvironmentSchedule
