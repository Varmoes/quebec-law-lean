import QuebecLaw.ResidentialLease.DwellingAccess

namespace QuebecLaw.ResidentialLease

example : article1930LesseeComplies false false false = true := rfl
example : article1930LesseeComplies true true false = false := rfl
example : article1930LesseeComplies true false true = false := rfl
example : article1930LesseeComplies true true true = true := rfl

example : article1931NoticeComplies .ascertainCondition false 1439 = false := by decide
example : article1931NoticeComplies .performWork false 1440 = true := by decide
example : article1931NoticeComplies .prospectiveAcquirerVisit true 0 = true := by decide
example : article1931NoticeComplies .other false 0 = true := rfl

example : article1932MayRefuseVisit 539 false true = true := by decide
example : article1932MayRefuseVisit 540 false true = false := by decide
example : article1932MayRefuseVisit 1260 false true = false := by decide
example : article1932MayRefuseVisit 1261 false true = true := by decide
example : article1932MayRefuseVisit 539 true true = false := by decide
example : article1932MayRefuseVisit 540 true false = true := by decide

example : article1933MayRefuseWorkAccess 419 false = true := by decide
example : article1933MayRefuseWorkAccess 420 false = false := by decide
example : article1933MayRefuseWorkAccess 1140 false = false := by decide
example : article1933MayRefuseWorkAccess 1141 false = true := by decide
example : article1933MayRefuseWorkAccess 1141 true = false := by decide

example : article1934MayInstallOrChangeAccessDevice true true = true := rfl
example : article1934MayInstallOrChangeAccessDevice true false = false := rfl
example : article1934MayInstallOrChangeAccessDevice false true = false := rfl
example : article1934CourtMayOrderAccess true = true := rfl

example : article1935ProhibitionBarred (.candidate .municipal) .electionCampaigning =
    true := rfl
example : article1935ProhibitionBarred .officialDelegateAppointedByNationalCommittee
    .referendumUnderAnAct = true := rfl
example : article1935ProhibitionBarred .authorizedRepresentative .electionCampaigning =
    true := rfl
example : article1935ProhibitionBarred .other .electionCampaigning = false := rfl
example : article1935ProhibitionBarred (.candidate .school) .other = false := rfl

end QuebecLaw.ResidentialLease
