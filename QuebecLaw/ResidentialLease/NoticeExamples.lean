import QuebecLaw.ResidentialLease.Notice

namespace QuebecLaw.ResidentialLease

example : noticeWindow ⟨some false, some .fixedAtLeastTwelveMonths⟩ =
    .ok ⟨.leaseExpiry, .calendarMonths, 3, 6⟩ := rfl

example : noticeWindow ⟨some false, some .fixedUnderTwelveMonths⟩ =
    .ok ⟨.leaseExpiry, .calendarMonths, 1, 2⟩ := rfl

example : noticeWindow ⟨some false, some .indeterminate⟩ =
    .ok ⟨.proposedModification, .calendarMonths, 1, 2⟩ := rfl

example : noticeWindow ⟨some true, some .fixedAtLeastTwelveMonths⟩ =
    .ok ⟨.leaseExpiry, .days, 10, 20⟩ := rfl

example : noticeWindow ⟨some true, some .fixedUnderTwelveMonths⟩ =
    .ok ⟨.leaseExpiry, .days, 10, 20⟩ := rfl

example : noticeWindow ⟨some true, some .indeterminate⟩ =
    .ok ⟨.proposedModification, .days, 10, 20⟩ := rfl

example : noticeWindow ⟨none, some .fixedAtLeastTwelveMonths⟩ =
    .error .whetherRoomLease := rfl

example : noticeWindow ⟨some true, none⟩ = .error .leaseTerm := rfl

private def roomWindow : NoticeWindow := ⟨.leaseExpiry, .days, 10, 20⟩

example : roomWindow.contains 9 = false := by decide
example : roomWindow.contains 10 = true := by decide
example : roomWindow.contains 20 = true := by decide
example : roomWindow.contains 21 = false := by decide
example : roomWindow.contains (-1) = false := by decide

end QuebecLaw.ResidentialLease
