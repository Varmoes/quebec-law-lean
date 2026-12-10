import QuebecLaw.MunicipalCode.Provisions496To540

namespace QuebecLaw.MunicipalCode.Provisions496To540

example : writtenNoticeCopyAttested False False True := by simp [writtenNoticeCopyAttested]

example : ¬ specialNoticeLanguageCompliant True False False True := by
  simp [specialNoticeLanguageCompliant]

example : specialNoticeTimeCompliant False False True 420 := by simp [specialNoticeTimeCompliant]
example : ¬ specialNoticeTimeCompliant True True True 420 := by simp [specialNoticeTimeCompliant]

example : specialNoticeElapsedDays 5 5 0 := by simp [specialNoticeElapsedDays]
example : ¬ ordinaryLocalPublicNoticeCompliant True True False True := by
  simp [ordinaryLocalPublicNoticeCompliant]

example : ¬ publicNoticeLeadTimeCompliant False 6 := by simp [publicNoticeLeadTimeCompliant]
example : ¬ municipalBulletinCompliant True True False True 7 := by simp [municipalBulletinCompliant]

example : ¬ unauthorizedActivityAccessBanCompliant True True True True True True 91 := by
  simp [unauthorizedActivityAccessBanCompliant]

example : ¬ accessBanContestSuspendsDecision True False := by
  simp [accessBanContestSuspendsDecision]

example : ¬ permitCancellationProceedingAvailable True True True True := by
  simp [permitCancellationProceedingAvailable]

example : ¬ alternativeRegionalBylawNoticeCompliant True True True 10 9 := by
  simp [alternativeRegionalBylawNoticeCompliant]

example : ¬ municipalBylawPublicationApprovalGate True True False := by
  simp [municipalBylawPublicationApprovalGate,
    QuebecLaw.CitiesAndTowns.Provisions526To560.bylawPublicationApprovalGate]

end QuebecLaw.MunicipalCode.Provisions496To540
