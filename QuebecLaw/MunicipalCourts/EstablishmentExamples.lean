import QuebecLaw.MunicipalCourts.Establishment

namespace QuebecLaw.MunicipalCourts.Establishment

example : commonCourtEstablishmentRoute .severalRegionalCounties False True True := by
  unfold commonCourtEstablishmentRoute
  decide

example : ¬ commonCourtEstablishmentRoute .extensionOfLocalCourt False True True := by
  unfold commonCourtEstablishmentRoute
  decide

example : courtAutomaticallySucceeds True True (.commonAtLeastTwo True True) := by
  unfold courtAutomaticallySucceeds
  decide

example : ¬ courtAutomaticallySucceeds True False (.local True) := by
  unfold courtAutomaticallySucceeds
  decide

example : governmentApprovalTarget true .agreement := rfl

example : approvalCommencementDay 50 (some 60) 65 := by
  unfold approvalCommencementDay
  decide

example : approvalCommencementDay 50 (some 70) 70 := by
  unfold approvalCommencementDay
  decide

example : civilMunicipalCourtJurisdiction False True False 2999999 := by
  unfold civilMunicipalCourtJurisdiction
  decide

example : ¬ civilMunicipalCourtJurisdiction False True False 3000000 := by
  unfold civilMunicipalCourtJurisdiction
  decide

example : ¬ outsideJudgeRestricted True True True False False True := by
  unfold outsideJudgeRestricted
  decide

end QuebecLaw.MunicipalCourts.Establishment
