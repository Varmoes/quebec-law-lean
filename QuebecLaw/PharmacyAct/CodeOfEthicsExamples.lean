import QuebecLaw.PharmacyAct.CodeOfEthics

namespace QuebecLaw.PharmacyAct.CodeOfEthics

example (law : Applicability) : ¬ urgentRefusalBar law False True True := by
  intro compliant
  exact (compliant.2 (Or.inr trivial)) trivial

example (law : Applicability) : ¬ conscienceDisclosureAndHelp law True True True False := by
  intro compliant
  exact (compliant.2 trivial).2.2

example (law : Applicability) (verified : law.verifiedArchivedApplicability) :
    selfAndFamilyServicesGate law True True False :=
  ⟨verified, fun _ => Or.inl trivial⟩

example (law : Applicability) : ¬ protectiveSecrecyDisclosure law True True True False := by
  intro compliant
  exact compliant.2.2.2.2

example (law : Applicability) (verified : law.verifiedArchivedApplicability) :
    accessRequestDeadline law 15 :=
  ⟨verified, by decide⟩

example (law : Applicability) : ¬ recordCorrectionReplyDeadline law 31 := by
  intro compliant
  exact (by decide : ¬ 31 ≤ 30) compliant.2

example (law : Applicability) : ¬ researchConsentAtEntryOrChange law False True False := by
  intro compliant
  exact compliant.2 (Or.inr trivial)

example (law : Applicability) (verified : law.verifiedArchivedApplicability) :
    advertisementRetentionPeriod law 3 :=
  ⟨verified, by decide⟩

end QuebecLaw.PharmacyAct.CodeOfEthics
