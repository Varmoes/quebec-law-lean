import QuebecLaw.HealthInformation.TransitionalProvisions

namespace QuebecLaw.HealthInformation.TransitionalProvisions

example : continuationTriggerSection .mandateOrContractUnderAccessOrHealthAct = 77 := rfl
example : continuationEnd 11 9 = 9 := rfl

example : ¬ transitionalRegisterRequired True True True False := by
  simp [transitionalRegisterRequired]

example : legacyRegulationTriggerSection .assistedProcreationSection44 = 192 := rfl

example : ¬ formerHealthInformationRulesApply True True := by
  simp [formerHealthInformationRulesApply]

example : ¬ legacyDecisionMayBeAppealed True False := by
  simp [legacyDecisionMayBeAppealed]

example : administeringMinister = .healthAndSocialServices := rfl

end QuebecLaw.HealthInformation.TransitionalProvisions
