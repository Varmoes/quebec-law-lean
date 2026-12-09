import QuebecLaw.CourtsOfJustice.CourtOrganizationAndAppealSittings

namespace QuebecLaw.CourtsOfJustice.CourtOrganizationAndAppealSittings

example : ¬ provinceWideGeneralJurisdiction .municipal := by
  unfold provinceWideGeneralJurisdiction
  decide

example : witnessRetaliationOffence True True True := by
  unfold witnessRetaliationOffence
  decide

example : appealCourtComposition 1 23 20 := by
  unfold appealCourtComposition
  decide

example : ¬ appealCourtComposition 1 23 21 := by
  unfold appealCourtComposition
  decide

example : ¬ statutoryAppealJurisdiction True True := by
  unfold statutoryAppealJurisdiction
  decide

example : ¬ ordinaryAppealSittingDayPermitted True False True False := by
  unfold ordinaryAppealSittingDayPermitted
  decide

example : outOfTermJudgmentSittingPermitted True True True := by
  unfold outOfTermJudgmentSittingPermitted
  decide

end QuebecLaw.CourtsOfJustice.CourtOrganizationAndAppealSittings
