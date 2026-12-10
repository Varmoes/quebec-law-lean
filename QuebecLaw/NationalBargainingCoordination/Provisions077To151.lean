import Std

namespace QuebecLaw.NationalBargainingCoordination.Provisions077To151

/-- N-0.1, s. 138. -/
def existingAssociationsGroupListDeadline (verifiedApplicableVersion : Prop)
    (groupExistedJune6_2025 sentRequiredListToChairAndSectoralNegotiator : Prop) (daysBeforeExpiry : Nat) : Prop :=
  verifiedApplicableVersion ∧ (groupExistedJune6_2025 → sentRequiredListToChairAndSectoralNegotiator ∧ 150 ≤ daysBeforeExpiry)

/-- N-0.1, s. 139. -/
def certifiedAssociationBoundOnlyByNationalClauses (verifiedApplicableVersion : Prop)
    (becameBoundUnder31ThirdParagraphOr32 agreementHasNationalClausesUnderFormerAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (becameBoundUnder31ThirdParagraphOr32 ∧ agreementHasNationalClausesUnderFormerAct)

/-- N-0.1, s. 140. -/
def frenchSchoolCommitteeExercisesMinisterialPowers (verifiedApplicableVersion : Prop)
    (committeeEstablishedUnderFormer30Paragraph1BeforeJune6_2025 actsForFrenchLanguageSchoolServiceCentres : Prop) (date : Nat) : Prop :=
  verifiedApplicableVersion ∧ (committeeEstablishedUnderFormer30Paragraph1BeforeJune6_2025 ∧ actsForFrenchLanguageSchoolServiceCentres ∧ date ≤ 20300331)

/-- N-0.1, s. 141. -/
def collegeCommitteeExercisesMinisterialPowers (verifiedApplicableVersion : Prop)
    (committeeEstablishedUnderFormer30Paragraph3BeforeJune6_2025 actsForColleges : Prop) (date : Nat) : Prop :=
  verifiedApplicableVersion ∧ (committeeEstablishedUnderFormer30Paragraph3BeforeJune6_2025 ∧ actsForColleges ∧ date ≤ 20300331)

/-- N-0.1, s. 142. -/
def healthCommitteeExercisesMinisterialPowers (verifiedApplicableVersion : Prop)
    (committeeEstablishedUnderFormer36BeforeJune6_2025 actsForHealthAndSocialServiceEmployers : Prop) (date : Nat) : Prop :=
  verifiedApplicableVersion ∧ (committeeEstablishedUnderFormer36BeforeJune6_2025 ∧ actsForHealthAndSocialServiceEmployers ∧ date ≤ 20300331)

/-- N-0.1, s. 143. -/
def transitionalManagementCommitteeDissolved (verifiedApplicableVersion : Prop)
    (committeeUnder140To142 : Prop) (date : Nat) : Prop :=
  verifiedApplicableVersion ∧ (committeeUnder140To142 ∧ 20300401 ≤ date)

/-- N-0.1, s. 144. -/
def savedCommitteeAgreement (verifiedApplicableVersion : Prop)
    (madeByMembersOfCommitteeCoveredBy144 agreementUnderFormer32 inForceOnJune6_2025 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (madeByMembersOfCommitteeCoveredBy144 ∧ agreementUnderFormer32 ∧ inForceOnJune6_2025)

/-- N-0.1, s. 145. -/
def continuePendingBargainingUnderFormerLaw (verifiedApplicableVersion : Prop)
    (negotiationsPendingJune6_2025 conditionsExpired requireNationalCoordination : Prop) : Prop :=
  verifiedApplicableVersion ∧ (negotiationsPendingJune6_2025 ∧ conditionsExpired ∧ requireNationalCoordination)

/-- N-0.1, s. 146. -/
def localRegionalClauseExpiryAlignment (verifiedApplicableVersion : Prop)
    (preJune6_2025LocalOrRegionalAgreementUnderR82 : Prop) (nationalExpiry localExpiry : Nat) : Prop :=
  verifiedApplicableVersion ∧ (preJune6_2025LocalOrRegionalAgreementUnderR82 → localExpiry = nationalExpiry)

/-- N-0.1, s. 147. -/
def mayAmendSavedLocalRegionalClause (verifiedApplicableVersion : Prop)
    (savedLocalOrRegionalClause unexpiredOnJune6_2025 afterJune6_2025 oldProcedureComplied authorizedPartiesUnderNewAct : Prop) (daysBeforeNationalExpiry : Nat) : Prop :=
  verifiedApplicableVersion ∧ (savedLocalOrRegionalClause ∧ unexpiredOnJune6_2025 ∧ afterJune6_2025 ∧ ((180 < daysBeforeNationalExpiry ∧ oldProcedureComplied) ∨ (daysBeforeNationalExpiry ≤ 180 ∧ authorizedPartiesUnderNewAct)))

/-- N-0.1, s. 148. -/
def mayAmendOtherUnexpiredNationalConditions (verifiedApplicableVersion : Prop)
    (requiresNationalCoordination outsideSection147 unexpiredOnJune6_2025 afterJune6_2025 partiesAuthorizedUnderAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiresNationalCoordination ∧ outsideSection147 ∧ unexpiredOnJune6_2025 ∧ afterJune6_2025 ∧ partiesAuthorizedUnderAct)

/-- N-0.1, s. 149. -/
def validatePreviouslyUnauthorizedClause (verifiedApplicableVersion : Prop)
    (negotiatedAndAgreedBeforeJune6_2025 actorLackedAuthorityUnderR82 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (negotiatedAndAgreedBeforeJune6_2025 ∧ actorLackedAuthorityUnderR82)

/-- N-0.1, s. 150. -/
def administrationByTreasuryBoardChair (verifiedApplicableVersion : Prop)
    (chairOfConseilDuTresorResponsible : Prop) : Prop :=
  verifiedApplicableVersion ∧ (chairOfConseilDuTresorResponsible)

/-- Sections 139 and 147 use the same cutoff for their distinct transitional rules. -/
inductive BargainingRegime where
  | formerActAsOfJune5_2025
  | nationalBargainingCoordinationAct
  deriving DecidableEq, Repr

/-- The caller identifies a qualifying condition or clause and supplies signed days until expiry. -/
def transitionalBargainingRegime (verifiedApplicableVersion transitionApplies : Prop)
    (daysUntilNationalExpiry : Int) (regime : BargainingRegime) : Prop :=
  verifiedApplicableVersion ∧ transitionApplies ∧
    regime = (if daysUntilNationalExpiry > 180 then .formerActAsOfJune5_2025
      else .nationalBargainingCoordinationAct)

/-- Section 144 maps the three legacy committees to the numbered section 43 bodies. -/
inductive SavedCommittee where
  | formerSection30Paragraph2
  | formerSection35Cree
  | formerSection35Kativik
  deriving DecidableEq, Repr

def committeeSuccessorNumber (verifiedApplicableVersion : Prop)
    (committee : SavedCommittee) (section43Number : Nat) : Prop :=
  verifiedApplicableVersion ∧ section43Number =
    (match committee with
      | .formerSection30Paragraph2 => 1
      | .formerSection35Cree => 2
      | .formerSection35Kativik => 3)

/-- Section 149. A validated national clause prevails over incompatible local or regional clauses. -/
def validatedNationalClausePrevails (verifiedApplicableVersion
    nationalClauseValidated incompatibleLocalOrRegionalClause : Prop) : Prop :=
  verifiedApplicableVersion ∧ nationalClauseValidated ∧ incompatibleLocalOrRegionalClause

end QuebecLaw.NationalBargainingCoordination.Provisions077To151
