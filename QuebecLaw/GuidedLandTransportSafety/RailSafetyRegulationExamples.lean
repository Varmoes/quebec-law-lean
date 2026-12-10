import QuebecLaw.GuidedLandTransportSafety.RailSafetyRegulation

namespace QuebecLaw.GuidedLandTransportSafety.RailSafetyRegulation

example : chapterOneApplies ⟨True⟩ False True := ⟨trivial, Or.inr trivial⟩

example : ¬ qualificationCertificateRequirementMet ⟨False⟩ True := fun h => h.1

example : appointmentAllowedUnderQualificationRule ⟨True⟩ False True :=
  ⟨trivial, Or.inr trivial⟩

example : ¬ operatorCannotKnowinglyAllowWork ⟨True⟩ True False := fun h => h.2.2

example : ¬ worksAnnouncementRequired ⟨True⟩ True True True := fun h => h.2.2 trivial

example : worksNoticeMeetsPublicationRequirements ⟨True⟩ True 60 :=
  ⟨trivial, trivial, by decide⟩

example : accidentNotificationAndReportExempt ⟨True⟩ False True :=
  ⟨trivial, Or.inr trivial⟩

end QuebecLaw.GuidedLandTransportSafety.RailSafetyRegulation
