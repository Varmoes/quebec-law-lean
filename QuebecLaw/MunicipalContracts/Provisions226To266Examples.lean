import QuebecLaw.MunicipalContracts.Provisions226To266

namespace QuebecLaw.MunicipalContracts.Provisions226To266

example : AtOrAboveReplacementThreshold256 True 10000000 10000000 := by
  simp [AtOrAboveReplacementThreshold256]

example : PriorLegislationContinues257 True False False True := by
  simp [PriorLegislationContinues257]

example : ¬ March24VersionApplies258 True True False 20250325 := by
  simp [March24VersionApplies258]

example : ¬ PriorDesignationDeemed259 True False := by simp [PriorDesignationDeemed259]

example : InterimThreshold260 .municipalCode124Paragraph2 true 100 200 = some 200 := rfl
example : InterimThreshold260 .listedCharterOrOrder false 100 200 = none := rfl

example : ¬ EarlierMinisterialOrderContinues261 True True := by
  simp [EarlierMinisterialOrderContinues261]

example : ¬ CompetitionAwardAuthorization262 True True True := by
  simp [CompetitionAwardAuthorization262]

example : ¬ ExistingRegulationContinues263 True False False := by
  simp [ExistingRegulationContinues263]

example : ¬ ReferenceRedirected264 True True True True := by simp [ReferenceRedirected264]

example : ActTakesPrecedence265 True True := by simp [ActTakesPrecedence265]

example : Administration266 112 true = .justice := rfl
example : Administration266 112 false = .municipalAffairs := rfl

end QuebecLaw.MunicipalContracts.Provisions226To266
