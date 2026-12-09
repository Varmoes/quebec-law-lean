import QuebecLaw.Jurors.Act

namespace QuebecLaw.Jurors.Act

example : ¬ hasBasicQualifications True True False := by
  unfold hasBasicQualifications
  decide

example : ¬ disqualifiedOnLanguageGround False False True := by
  unfold disqualifiedOnLanguageGround
  decide

example : ¬ ageExemptionGround 64 := by
  unfold ageExemptionGround
  decide

example : extendsSpousalDisqualification .indictableOffence = true := rfl
example : extendsSpousalDisqualification .firefighter = false := rfl
example : extendsSpousalExemption .age = true := rfl
example : municipalityListDeadline = (9, 15) := rfl
example : electorListDeadline = (9, 30) := rfl
example : ¬ juryListInForce True True := by
  unfold juryListInForce
  decide

example : languageComposition 6 6 .mixed := by unfold languageComposition; decide
example : ¬ languageComposition 7 5 .mixed := by unfold languageComposition; decide
example : ¬ panelSizeAuthorized 149 False := by
  unfold panelSizeAuthorized
  decide

example : panelForDrawPosition 3 5 = some 3 := rfl
example : panelForDrawPosition 0 5 = none := rfl
example : summonsNoticeTimely 30 none := Nat.le_refl _
example : ¬ summonsNoticeTimely 20 (some 7) := by unfold summonsNoticeTimely; decide

example : sheriffApplicationTimely 30 20 := by
  unfold sheriffApplicationTimely
  decide

example : ¬ sheriffApplicationTimely 29 19 := by
  unfold sheriffApplicationTimely
  decide

example : deferredJurorPanelSession false 2 3 = 3 := rfl
example : additionalJurorNoticeDays = 8 := rfl

example : alternateListSourceAuthorized False True True True := by
  unfold alternateListSourceAuthorized
  decide

example : ¬ publishedRuleInForce 20260101 20260131 (some 20260201) := by unfold publishedRuleInForce; decide

example : electorInformationMisuse True True True True False := by
  unfold electorInformationMisuse
  decide

example : electorInformationFineBounds false = (100, 1000) := rfl
example : electorInformationFineBounds true = (200, 2000) := rfl
example : expressCharterClauseApplies 37 false = true := rfl
example : expressCharterClauseApplies 38 false = false := rfl

example : ¬ historicalProvisionRepealed True True 57 := by
  unfold historicalProvisionRepealed
  decide

example : historicalProvisionRepealed True True 58 := by
  unfold historicalProvisionRepealed
  decide

end QuebecLaw.Jurors.Act
