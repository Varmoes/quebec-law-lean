namespace QuebecLaw.HigherEducationMinistry.Provisions186To221

/-- M-15.1.0.1, s. 206. The four source sections of M-15. -/
def educationMinistrySectionTransfer (verifiedApplicableVersion : Prop)
    (sourceSection : String) (destinationSection : Nat) : Prop :=
  verifiedApplicableVersion ∧
    ((sourceSection = "13.1" ∧ destinationSection = 17) ∨
      (sourceSection = "13.3" ∧ destinationSection = 18) ∨
      (sourceSection = "13.4" ∧ destinationSection = 19) ∨
      (sourceSection = "13.7" ∧ destinationSection = 20))

/-- M-15.1.0.1, s. 207. Source labels include five inserted sections of M-30.01. -/
def economicDevelopmentResearchSectionTransfer (verifiedApplicableVersion : Prop)
    (sourceMain sourceInsert destinationSection : Nat) : Prop :=
  verifiedApplicableVersion ∧
    (if sourceInsert = 0 then
      (46 ≤ sourceMain ∧ sourceMain ≤ 50 ∧ destinationSection = sourceMain - 25) ∨
      (51 ≤ sourceMain ∧ sourceMain ≤ 73 ∧ destinationSection = sourceMain - 22) ∨
      (74 ≤ sourceMain ∧ sourceMain ≤ 76 ∧ destinationSection = sourceMain - 21) ∨
      (77 ≤ sourceMain ∧ sourceMain ≤ 83 ∧ destinationSection = sourceMain - 20)
    else
      (sourceMain = 50 ∧ 1 ≤ sourceInsert ∧ sourceInsert ≤ 3 ∧ destinationSection = 25 + sourceInsert) ∨
      (sourceMain = 73 ∧ sourceInsert = 1 ∧ destinationSection = 52) ∨
      (sourceMain = 76 ∧ sourceInsert = 1 ∧ destinationSection = 56))

/-- M-15.1.0.1, s. 208. Source labels are the inserts 45.1–45.14 of M-30.01. -/
def economicDevelopmentScienceSectionTransfer (verifiedApplicableVersion : Prop)
    (sourceInsert destinationSection : Nat) : Prop :=
  verifiedApplicableVersion ∧ 1 ≤ sourceInsert ∧ sourceInsert ≤ 14 ∧ destinationSection = 63 + sourceInsert

/-- M-15.1.0.1, s. 209. Interpretation rule for qualifying references in other documents. -/
def higherEducationReferenceSubstitutionGate (verifiedApplicableVersion contextRequiresOtherwise
    documentIsActOrRegulation coveredPredecessorReference matterUnderHigherEducationMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ ¬ contextRequiresOtherwise ∧ ¬ documentIsActOrRegulation ∧
    coveredPredecessorReference ∧ matterUnderHigherEducationMinister

/-- M-15.1.0.1, s. 210. Attribution of the regulation to the Minister. -/
def privateCollegeRegulationDeemedMadeByHigherEducationMinister (verifiedApplicableVersion : Prop)
    (chapter : String) (regulationNumber : Nat) : Prop :=
  verifiedApplicableVersion ∧ chapter = "E-9.1" ∧ regulationNumber = 4

/-- M-15.1.0.1, s. 211. Temporary permission to maintain a single guarantee. -/
def privateEducationSingleGuaranteeTransition (verifiedApplicableVersion providerCoveredBySection8
    servesLevelsUnderBothMinisters : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ providerCoveredBySection8 ∧ servesLevelsUnderBothMinisters ∧
    20140105 ≤ dateYYYYMMDD ∧ dateYYYYMMDD ≤ 20140630

/-- M-15.1.0.1, s. 212. Transfer of relevant predecessor records. -/
def higherEducationPredecessorRecordsTransferDuty (verifiedApplicableVersion predecessorMinistryRecord
    relatesToHigherEducationMinisterJurisdiction transferredToHigherEducationMinistry : Prop) : Prop :=
  verifiedApplicableVersion ∧
    (predecessorMinistryRecord ∧ relatesToHigherEducationMinisterJurisdiction → transferredToHigherEducationMinistry)

/-- M-15.1.0.1, s. 213. Continuation without continuance of suit. -/
def higherEducationPendingProceedingSuccession (verifiedApplicableVersion concernedPredecessorMinisterWasParty
    subjectMatterTransferred continuedWithoutContinuanceOfSuit : Prop) : Prop :=
  verifiedApplicableVersion ∧
    (concernedPredecessorMinisterWasParty ∧ subjectMatterTransferred → continuedWithoutContinuanceOfSuit)

/-- M-15.1.0.1, s. 214. Holdover on the same terms for a covered changed body. -/
def higherEducationAffectedMemberHoldover (verifiedApplicableVersion affectedMember replacedOrReappointed
    remainsOnSameTerms : Prop) : Prop :=
  verifiedApplicableVersion ∧ (affectedMember ∧ ¬ replacedOrReappointed → remainsOnSameTerms)

/-- M-15.1.0.1, s. 215. The vacancy rule for four unexplained absences before new by-laws. -/
def financialAccessibilityCommitteeInterimVacancy (verifiedApplicableVersion committeeBylawsInForce : Prop)
    (consecutiveUnexplainedAbsences : Nat) : Prop :=
  verifiedApplicableVersion ∧ ¬ committeeBylawsInForce ∧ 4 ≤ consecutiveUnexplainedAbsences

/-- M-15.1.0.1, s. 216. Transfer of affected personnel. -/
def higherEducationPersonnelTransferDuty (verifiedApplicableVersion coveredPredecessorPersonnel
    functionsWithinHigherEducationMinisterJurisdiction becomesHigherEducationMinistryStaff : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPredecessorPersonnel ∧ functionsWithinHigherEducationMinisterJurisdiction →
    becomesHigherEducationMinistryStaff)

/-- M-15.1.0.1, s. 217. Appropriation transfer authority during fiscal 2013–2014. -/
def higherEducationAppropriationTransferGate (verifiedApplicableVersion ministersConsulted coveredPairOfMinistries
    withinScopeDeterminedByConseilDuTresor reflectsAllocationOfResponsibilities : Prop) (fiscalStartYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ ministersConsulted ∧ coveredPairOfMinistries ∧
    withinScopeDeterminedByConseilDuTresor ∧ reflectsAllocationOfResponsibilities ∧ fiscalStartYear = 2013

/-- M-15.1.0.1, s. 218. The special effective-date gate for a published regulation specifying a date. -/
def higherEducationTransitionRegulationDateGate (verifiedApplicableVersion necessaryConsequentialOrTransitionRegulation
    published specifiesApplicationDate : Prop) (applicationDateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ necessaryConsequentialOrTransitionRegulation ∧
    published ∧ specifiesApplicationDate ∧ 20140105 ≤ applicationDateYYYYMMDD

end QuebecLaw.HigherEducationMinistry.Provisions186To221
