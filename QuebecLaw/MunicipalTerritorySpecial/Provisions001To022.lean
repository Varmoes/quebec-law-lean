namespace QuebecLaw.MunicipalTerritorySpecial.Provisions001To022

/-- The instrument-level archive identifies repeal effective 1 January 1989. -/
def historicalScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ dateYYYYMMDD < 19890101

/-- O-8, s. 1. -/
def statutoryMunicipalityDefinition (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (constitutedUnderAct : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (constitutedUnderAct)

/-- O-8, s. 2. -/
def municipalityLettersPatentGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (unorganizedTerritory ministerConsidersOrdinaryConstitutionNotImmediatelyDesirable : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (unorganizedTerritory ∧ ministerConsidersOrdinaryConstitutionNotImmediatelyDesirable)

/-- O-8, s. 3. -/
def inhabitantsBecomeCorporation (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (constitutingLettersPatentInForce : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (constitutingLettersPatentInForce)

/-- O-8, s. 4. -/
def annexationLettersPatentGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (contiguousTerritory noLocalMunicipalOrganization : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (contiguousTerritory ∧ noLocalMunicipalOrganization)

/-- O-8, s. 5. -/
def governingStatuteProvisionApplies
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (selectedByGovernment consistentWithAct : Prop) (declaredInapplicableByLettersPatent : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (selectedByGovernment ∧ consistentWithAct ∧ declaredInapplicableByLettersPatent = false)

/-- O-8, s. 6. -/
def regionalCountyRepresentativeMayVote
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (representsCodeMunicipality : Prop) (hasAnyCodeRepresentative : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (representsCodeMunicipality ∨ hasAnyCodeRepresentative = false)

/-- O-8, s. 10. -/
def designatedAreaCommitteeMandatory
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (areaDeterminedByMinister : Prop) (permanentInhabitants : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (areaDeterminedByMinister ∧ 100 ≤ permanentInhabitants)

/-- O-8, s. 11. -/
def committeeDecisionApprovalGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (powersDelegated councilApproved : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (powersDelegated ∧ councilApproved)

/-- O-8, s. 12. -/
def committeeQuorum (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (membersPresent totalMembers : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (membersPresent ≤ totalMembers ∧ totalMembers < 2 * membersPresent)

/-- O-8, s. 13. -/
def committeeSeatVacant
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (death failedTimelyOath termExpired secretaryTreasurerReceivedResignation : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (death ∨ failedTimelyOath ∨ termExpired ∨ secretaryTreasurerReceivedResignation)

/-- O-8, s. 14. -/
def vacancyFillingConforms
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (followedApplicableAppointmentOrElection limitedToUnexpiredTerm : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (followedApplicableAppointmentOrElection ∧ limitedToUnexpiredTerm)

/-- O-8, s. 15. -/
def formerProceedingContinues (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (inForceAtConversion : Prop) (amendedReplacedOrSetAside : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (inForceAtConversion ∧ amendedReplacedOrSetAside = false)

/-- O-8, s. 16. -/
def governmentConversionGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (eligibleMunicipality : Prop) (noLongerMeetsConstitutionConditions councilCannotBeChosenUnderGoverningLaw : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (eligibleMunicipality ∧
    (noLongerMeetsConstitutionConditions ∨ councilCannotBeChosenUnderGoverningLaw))

/-- O-8, s. 17. -/
def statutorySuccessionTriggered (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (section16ConversionInEffect : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (section16ConversionInEffect)

/-- O-8, s. 18. -/
def powersIncludeCountyFunctions (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (municipalityConstitutedUnderAct : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (municipalityConstitutedUnderAct)

/-- O-8, s. 19. -/
def lettersPatentPublicationAndDate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (gazettePublication governmentDeterminedCommencement : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (gazettePublication ∧ governmentDeterminedCommencement)

/-- O-8, s. 21. -/
def municipalExpenseRepaymentGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ministerExpenseForMunicipality governmentDeterminedExtentAndManner : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerExpenseForMunicipality ∧ governmentDeterminedExtentAndManner)

end QuebecLaw.MunicipalTerritorySpecial.Provisions001To022
