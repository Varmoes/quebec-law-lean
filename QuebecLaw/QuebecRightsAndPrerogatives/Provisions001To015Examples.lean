import QuebecLaw.QuebecRightsAndPrerogatives.Provisions001To015

namespace QuebecLaw.QuebecRightsAndPrerogatives.Provisions001To015Examples

open QuebecLaw.QuebecRightsAndPrerogatives.Provisions001To015

example : referendumWinningOption True True 51 100 :=
  ⟨True.intro, True.intro, by decide, by decide⟩

example : referendumWinningOption True True 51 101 :=
  ⟨True.intro, True.intro, by decide, by decide⟩

example : ¬ referendumWinningOption True True 50 100 :=
  fun result => (by decide : ¬ 100 / 2 + 1 ≤ 50) result.2.2.2

example : ¬ referendumWinningOption True True 1 0 :=
  fun result => (by decide : ¬ 1 ≤ 0) result.2.2.1

example : ¬ internationalAgreementBindingPrerequisites True True True False False True :=
  fun approval => (approval.2 ⟨True.intro, True.intro⟩).2.elim id id

example : ¬ territorialAlterationConsent True True False :=
  fun alteration => alteration.2 True.intro

end QuebecLaw.QuebecRightsAndPrerogatives.Provisions001To015Examples
