import QuebecLaw.HistoricalPublicAccountability.Provisions001To010

namespace QuebecLaw.HistoricalPublicAccountability.Provisions001To010

private def historical : Applicability := ⟨True⟩

example : administrativeAccountability historical .exerciserOfDeputyMinisterPowers := by
  simp [administrativeAccountability, historical]

example : annualCommitteeHearings historical 1 0 False := by
  simp [annualCommitteeHearings, historical]

example : ¬ annualCommitteeHearings historical 1 0 True := by
  simp [annualCommitteeHearings, historical]

example : ¬ annualCommitteeHearings historical 0 1 True := by
  simp [annualCommitteeHearings, historical]

example : annualCommitteeHearingScope historical True True True False False := by
  simp [annualCommitteeHearingScope, historical]

example : ¬ annualCommitteeHearingScope historical True True True True False := by
  simp [annualCommitteeHearingScope, historical]

example : administeringMinisterDesignation historical True := by
  simp [administeringMinisterDesignation, historical]

example : ¬ administeringMinisterDesignation ⟨False⟩ True := by
  simp [administeringMinisterDesignation]

end QuebecLaw.HistoricalPublicAccountability.Provisions001To010
