import QuebecLaw.SchoolElections.Provisions451To525

namespace QuebecLaw.SchoolElections.Provisions451To525

private def verified : Applicability := ⟨True⟩

example : unauthorizedSittingFine verified True 50 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : ¬ offense21920Fine verified True 99 :=
  fun h => (by decide : ¬ 100 ≤ 99) h.2.2.1

example : ¬ corruptElectoralPractice verified True True := fun h => h.2.2 trivial

example : penalProceedingPrescribed verified True false 5 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ penalProceedingPrescribed verified True true 5 :=
  fun h => (by decide : ¬ penalPrescriptionYears true ≤ 5) h.2.2

example : legacyReferenceRedirects verified True 168 :=
  ⟨trivial, trivial, Or.inr (Or.inr ⟨by decide, by decide⟩)⟩

example : ¬ electoralListUseAndDisclosure verified True True False True True True :=
  fun h => (h.2.2 trivial).1

example : ¬ testVotingMethodAgreement verified True True True True True False :=
  fun h => h.2.2.2.2.2 trivial

example : electoralAnnualReportTabling verified True 30 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ archivedEducationMinisterResponsible ⟨False⟩ True := fun h => h.1

end QuebecLaw.SchoolElections.Provisions451To525
