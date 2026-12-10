namespace QuebecLaw.NationalAssembly.Schedules

/-- A-23.1 Schedule I, section 15. Selected commitments in the member's oath. -/
def memberOath (verifiedScheduleApplies memberIdentified underOath loyaltyToPeopleOfQuebec
    performanceHonestAndJust underQuebecConstitution : Prop) : Prop :=
  verifiedScheduleApplies ∧ memberIdentified ∧ underOath ∧ loyaltyToPeopleOfQuebec ∧
    performanceHonestAndJust ∧ underQuebecConstitution

/-- A-23.1 Schedule II, section 52. The witness swears to the whole truth. -/
def witnessOath (verifiedScheduleApplies witnessIdentified underOath
    promisesWholeTruthAndNothingElse : Prop) : Prop :=
  verifiedScheduleApplies ∧ witnessIdentified ∧ underOath ∧ promisesWholeTruthAndNothingElse

/-- A-23.1 consolidation, first clause. Two predecessor sections are excepted. -/
def assemblyOriginalConsolidationRepeals
    (verifiedScheduleApplies targetInJanuary1983Edition revisedChapterCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ targetInJanuary1983Edition ∧ revisedChapterCommenced ∧
    targetSection ≠ 144 ∧ targetSection ≠ 170

inductive AssemblyPredecessorUnit where
  | section (number : Nat)
  | paragraph (sectionNumber paragraphNumber : Nat)
  | scheduleII

def assemblyJulyTarget : AssemblyPredecessorUnit → Prop
  | .section n => (33 ≤ n ∧ n ≤ 36) ∨ (40 ≤ n ∧ n ≤ 140) ∨ n ∈ [38, 147, 159, 164]
  | .paragraph s p => (s = 141 ∧ p = 2) ∨ (s = 167 ∧ p = 1)
  | .scheduleII => True

/-- A-23.1 consolidation, second clause. Paragraph and schedule targets are explicit. -/
def assemblyJulyUpdateRepeals
    (verifiedScheduleApplies targetInJuly1983Edition updateCommenced : Prop)
    (target : AssemblyPredecessorUnit) : Prop :=
  verifiedScheduleApplies ∧ targetInJuly1983Edition ∧ updateCommenced ∧ assemblyJulyTarget target

/-- A-23.1 consolidation, third clause. Applies to the March 1990 version of two sections. -/
def assemblyMarchUpdateRepeals
    (verifiedScheduleApplies targetInMarch1990Edition updateCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ targetInMarch1990Edition ∧ updateCommenced ∧
    (targetSection = 37 ∨ targetSection = 39)

/-- C-23.1 Schedule, section 68. Commissioner oath and qualified confidentiality. -/
def ethicsCommissionerOath (verifiedScheduleApplies commissionerIdentified underOath
    performanceHonestAndJust preservesConfidentialityUnlessAuthorized : Prop) : Prop :=
  verifiedScheduleApplies ∧ commissionerIdentified ∧ underOath ∧ performanceHonestAndJust ∧
    preservesConfidentialityUnlessAuthorized

/-- C-52.1 repeal schedule. The January 1983 version of S.Q. 1982, c. 66 is
    reached subject to the section 74 exception. -/
def employmentConsolidationRepeals
    (verifiedScheduleApplies targetInJanuary1983Edition revisedChapterCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ targetInJanuary1983Edition ∧ revisedChapterCommenced ∧
    targetSection ≠ 74

/-- E-18 repeal schedule. The source is the December 1977 version of R.S.Q. 1964, c. 9. -/
def executiveConsolidationRepeals
    (verifiedScheduleApplies targetInDecember1977EditionOfChapter9 revisedChapterCommenced :
      Prop) : Prop :=
  verifiedScheduleApplies ∧ targetInDecember1977EditionOfChapter9 ∧ revisedChapterCommenced

/-- L-1 repeal schedule. The source is the December 1977 version of R.S.Q. 1964, c. 6. -/
def legislatureConsolidationRepeals
    (verifiedScheduleApplies targetInDecember1977EditionOfChapter6 revisedChapterCommenced :
      Prop) : Prop :=
  verifiedScheduleApplies ∧ targetInDecember1977EditionOfChapter6 ∧ revisedChapterCommenced

end QuebecLaw.NationalAssembly.Schedules
