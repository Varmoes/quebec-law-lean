import QuebecLaw.DisclosureReprisals.ProtectedDisclosuresAndComplaints

namespace QuebecLaw.DisclosureReprisals

example : section1ProtectedDisclosure .compliesWithDisclosureActSection6OrSection7Paragraph1 =
    true := rfl
example : section1ProtectedDisclosure (.toPublicBodyWhereSenderExercisesFunction true .committed) =
    true := rfl
example : section1ProtectedDisclosure
    (.toPersonPartnershipEntityOrGroupWhereSenderExercisesFunction true false .aboutToBeCommitted) =
    false := rfl
example : section1Wrongdoing true = true := rfl
example : section2StateBound = true := rfl
example : section3ReprisalProhibited true .relationshipWithPersonWhoDisclosedOrExercisedRight =
    true := rfl
example : section3ReprisalThreatProhibited true .other = false := rfl
example : section4ParentStatus false true true = false := rfl
example : section4ParentStatus false true false = true := rfl
example : section4ListedReprisalMeasure true false .childSuspensionOrExpulsion = false := rfl
example : section4ListedReprisalMeasure true true .childSuspensionOrExpulsion = true := rfl
example : section4ListedReprisalMeasure false false .otherSanction = true := rfl
example : section5PublicProtectorComplaintAvailable true 90 = true := rfl
example : section5PublicProtectorComplaintAvailable true 91 = false := rfl
example : section5RepresentativeMayFile .association true false = false := rfl
example : section5LateFilingReliefPermitted true = true := rfl
example : section6RefusalToProcessPermitted false true false = true := rfl
example : section7RefusalNotificationComplies true true true false = false := rfl
example : section7TribunalFilingTimelyAfterRefusal true 90 = true := rfl
example : section7TribunalFilingTimelyAfterRefusal true 91 = false := rfl
example : section8PublicProtectorMayAppointMediator false true = false := rfl

end QuebecLaw.DisclosureReprisals
