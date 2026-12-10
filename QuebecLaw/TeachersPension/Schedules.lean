namespace QuebecLaw.TeachersPension.Schedules

/-- Schedule I, selected institution categories. An agreement-based institution
    is covered during the verified agreement term. -/
def selectedInstitutionCoverage
    (verifiedScheduleApplies publicSchoolAuthority quebecGovernmentInstitution generalVocationalCollege
      privateEducationAgreementInTerm accreditedForSubsidies universityOfQuebecInstitution : Prop) :
    Prop :=
  verifiedScheduleApplies ∧
    (publicSchoolAuthority ∨ quebecGovernmentInstitution ∨ generalVocationalCollege ∨
      privateEducationAgreementInTerm ∨ accreditedForSubsidies ∨ universityOfQuebecInstitution)

/-- Schedule II, selected recognized associations and organizations.
    The underlying position requirements remain separate. -/
def selectedOrganizationListed
    (verifiedScheduleApplies recognizedTeachersAssociation recognizedEducationOrganization
      agencyAffiliatedWithTeachersAssociation : Prop) : Prop :=
  verifiedScheduleApplies ∧ (recognizedTeachersAssociation ∨ recognizedEducationOrganization ∨
    agencyAffiliatedWithTeachersAssociation)

inductive PredecessorUnit where
  | section1SpecifiedPart | section3a | section3bSpecifiedPart | section25aSpecifiedPart
  | section29SpecifiedPart | section30 | section31SpecifiedPart | section32 | section34
  | section35 | otherUnit
  deriving DecidableEq

/-- The repeal schedule concerns S.Q. 1965, first session, c. 68 as in force
    December 31, 1977. The exact scope of the partial exceptions must be verified. -/
def consolidationRepeals
    (verifiedScheduleApplies belongsToDecember1977Edition revisedChapterCommenced : Prop)
    (unit : PredecessorUnit) : Prop :=
  verifiedScheduleApplies ∧ belongsToDecember1977Edition ∧ revisedChapterCommenced ∧
    unit = .otherUnit

end QuebecLaw.TeachersPension.Schedules
