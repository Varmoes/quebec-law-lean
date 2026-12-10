namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions101To150

/-- Verify the archived version, territorial and institutional scope, and any
controlling rule on application before using this legacy school-board text. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- §70. The tax recipient changes as of 1 July after declaration notice. -/
def neighboringSchoolTaxPayable (law : Applicability)
    (qualifyingSection69DeclarationNotified atOrAfterFollowingJulyFirst : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ qualifyingSection69DeclarationNotified ∧
    atOrAfterFollowingJulyFirst

/-- §70. Distinct reporting and exclusion from the specified grant apportionment. -/
def neighboringChildrenAccountingComplies (law : Applicability)
    (speciallyMentionedInReport excludedFromGrantApportionment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ speciallyMentionedInReport ∧ excludedFromGrantApportionment

/-- §71. Notice to both boards and the Minister is simultaneous, and states the
required affiliation and desired change. Section 62 remains applicable. -/
def cessationNoticeQualifies (law : Applicability)
    (section62IssueResolved simultaneousNoticeToBothBoardsAndMinister
      beforeAprilFirst requiredStatements : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ section62IssueResolved ∧
    simultaneousNoticeToBothBoardsAndMinister ∧ beforeAprilFirst ∧ requiredStatements

/-- §72. Both boards' authorized recipients receive the §71 notice. -/
def schoolBoardJurisdictionBegins (law : Applicability)
    (qualifyingNoticeReceivedByBothBoards atOrAfterApplicableJulyFirst : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ qualifyingNoticeReceivedByBothBoards ∧
    atOrAfterApplicableJulyFirst

def schoolTaxPayableAfterCessation (law : Applicability)
    (qualifyingNoticeReceivedByBothBoards atOrAfterApplicableJulyFirst ratepayer : Prop) : Prop :=
  schoolBoardJurisdictionBegins law qualifyingNoticeReceivedByBothBoards
    atOrAfterApplicableJulyFirst ∧ ratepayer

/-- §73. Legal personality, succession, capacity to litigate, and capacity to act
within the purposes of constitution. -/
def schoolBoardLegalCapacity (law : Applicability)
    (constitutedMunicipalBody litigationOrActWithinConstitutivePurposes : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ constitutedMunicipalBody ∧
    litigationOrActWithinConstitutivePurposes

def schoolBoardNameChangeEffective (law : Applicability)
    (commissionersPetition ministerRecommendation governmentOrder gazettePublished : Prop)
    (elapsedDaysSincePublication : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ commissionersPetition ∧ ministerRecommendation ∧
    governmentOrder ∧ gazettePublished ∧ 8 ≤ elapsedDaysSincePublication

/-- §74. Commissioner seats on the executive committee. Nonvoting members are
separate from the count. -/
def executiveCommissionerCompositionComplies (law : Applicability)
    (councilCommissioners executiveCommissioners : Nat)
    (chairIncluded annuallyAppointedAtSection169Session nonvotingMembersRecognized : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧
    executiveCommissioners = (if councilCommissioners = 9 then 3 else 5) ∧
    chairIncluded ∧ annuallyAppointedAtSection169Session ∧ nonvotingMembersRecognized

/-- §74.1. Specified limits on the role of a parents' committee representative. -/
def parentsRepresentativeActionBarred (law : Applicability)
    (votesOnCommissionerMotion participatesInExecutiveAppointment
      participatesInRegionalCommissionerAppointment memberOfRegionalBoardUnderCitedSections :
      Prop) : Prop :=
  law.verifiedArchivedApplicability ∧
    (votesOnCommissionerMotion ∨ participatesInExecutiveAppointment ∨
      participatesInRegionalCommissionerAppointment ∨ memberOfRegionalBoardUnderCitedSections)

inductive InterimActor where
  | minister
  | administrator
  deriving DecidableEq

/-- §75. Lack of quorum triggers temporary ministerial control or an authorized
delegation. The board remains in existence. -/
def interimBoardPowersAuthorized (law : Applicability) (actor : InterimActor)
    (commissionerQuorumUnavailable reorganized appointedAndDelegated : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ commissionerQuorumUnavailable ∧ ¬ reorganized ∧
    (actor = .administrator → appointedAndDelegated)

/-- §76. Acts generally need a resolution from a regular or special session,
subject to the named exceptions. -/
def commissionerAdministrativeResolutionRule (law : Applicability)
    (fallsUnderNamedException regularOrSpecialSessionResolution : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧
    (fallsUnderNamedException ∨ regularOrSpecialSessionResolution)

/-- §77. The ordinary rule extends within controlled school municipalities
unless displaced by statutory text or context. -/
def dissentientCommissionerRuleExtends (law : Applicability)
    (appliesToOrdinaryCommissioners municipalityUnderControl
      contraryText contextLimitsToOrdinaryCommissioners : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ appliesToOrdinaryCommissioners ∧ municipalityUnderControl ∧
    ¬ contraryText ∧ ¬ contextLimitsToOrdinaryCommissioners

end QuebecLaw.CreeInuitNaskapiEducation.Provisions101To150
