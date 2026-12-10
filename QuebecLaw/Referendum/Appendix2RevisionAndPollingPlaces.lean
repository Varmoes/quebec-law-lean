import QuebecLaw.Referendum.Appendix2Positions001To088

namespace QuebecLaw.Referendum.Appendix2RevisionAndPollingPlaces

open QuebecLaw.Referendum.Appendix2Positions001To088 (Applicability LeaveRole)

inductive RecipientRole where
  | officialDelegate
  | nationalCommittee
  | candidate
  | authorizedParty
  deriving DecidableEq

inductive Proceeding where
  | election
  | referendum
  deriving DecidableEq

inductive ArchiveLanguage where
  | french
  | english
  deriving DecidableEq

/-- Adapted s. 218. The amended references address delegates and committees
at different paragraphs of the verified base. -/
def revisionRecipient (law : Applicability) (paragraph : Nat) (role : RecipientRole) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧
    (((paragraph = 1 ∨ paragraph = 2) ∧ role = .officialDelegate) ∨
      (paragraph = 4 ∧ role = .nationalCommittee))

/-- Adapted s. 231.2. The second paragraph refers to the official delegate. -/
def firstOutsideVotingRevisionRole (law : Applicability) (role : RecipientRole) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ role = .officialDelegate

/-- Adapted s. 231.2.1. The substituted class consists of every national committee. -/
def outsideVotingListDistribution (law : Applicability)
    (sentToEachNationalCommittee : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ sentToEachNationalCommittee

/-- Adapted s. 231.14. The second paragraph's named role is the official delegate. -/
def finalOutsideVotingRevisionRole (law : Applicability) (role : RecipientRole) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ role = .officialDelegate

/-- Adapted s. 233. The specified temporal or procedural reference is to the referendum. -/
def outsideVotingRemovalProceeding (law : Applicability) (proceeding : Proceeding) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ proceeding = .referendum

/-- Adapted s. 251. The inserted chair and delegate roles receive the base
employment benefits during eligible leave except remuneration. The already
existing official-agent language is separately resolved against the base. -/
def benefitsForAddedLeaveRoles (law : Applicability) (role : LeaveRole)
    (eligibleLeave benefitsOtherThanPayRetained : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧
    (role = .committeeChair ∨ role = .officialDelegate) ∧ eligibleLeave ∧ benefitsOtherThanPayRetained

/-- Adapted s. 259.1. The compatible base's display regime is read in the referendum period. -/
def referendumDisplayRestriction (law : Applicability)
    (inReferendumPeriod restrictionProvidedByReferendumRegime : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧
    (inReferendumPeriod → restrictionProvidedByReferendumRegime)

/-- Adapted s. 259.2. Both texts adapt the first paragraph. Only the English
appendix gives an explicit second-paragraph substitution. -/
def propertyDisplaySubstitution (law : Applicability) (edition : ArchiveLanguage)
    (paragraph : Nat) (proceeding : Proceeding) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ proceeding = .referendum ∧
    (paragraph = 1 ∨ (edition = .english ∧ paragraph = 2))

/-- Adapted s. 259.3. Apply the compatible traffic, signage and safety
conditions to referendum displays. -/
def referendumDisplaySafety (law : Applicability)
    (noTrafficObstruction noVisualRoadSignInterference noRoadOrPublicSafetyRisk : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ noTrafficObstruction ∧
    noVisualRoadSignInterference ∧ noRoadOrPublicSafetyRisk

/-- Adapted s. 259.4. The verified heritage site restriction applies to
referendum displays. -/
def referendumHeritageDisplayProhibition (law : Applicability)
    (siteProhibitedByCompatibleBase : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ siteProhibitedByCompatibleBase

/-- Adapted s. 259.5. Both texts adapt the first paragraph. Only the English
appendix gives an explicit second-paragraph substitution. -/
def restrictedPlaceDisplaySubstitution (law : Applicability) (edition : ArchiveLanguage)
    (paragraph : Nat) (proceeding : Proceeding) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ proceeding = .referendum ∧
    (paragraph = 1 ∨ (edition = .english ∧ paragraph = 2))

/-- Adapted s. 259.7. The official delegate is the nonemergency notification
recipient under the compatible third paragraph. -/
def referendumPoleRemovalNotice (law : Applicability)
    (removalUnderCompatibleBase emergency officialDelegateAdvised : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧
    (removalUnderCompatibleBase ∧ ¬ emergency → officialDelegateAdvised)

/-- Adapted s. 259.8. The specified party or candidate role shifts to the
national committee. Private-intervenor treatment is a separate base question. -/
def referendumDisplayRemovalResponsibility (law : Applicability)
    (coveredCommitteeRelatedDisplay enforcementRemovalAndCostRecoveryInvoked lateRemoval
      prescribedNoticeExpired concernedNationalCommitteeCharged : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧
    (coveredCommitteeRelatedDisplay ∧ enforcementRemovalAndCostRecoveryInvoked →
      lateRemoval ∧ prescribedNoticeExpired ∧ concernedNationalCommitteeCharged)

/-- Adapted s. 259.9. National committees have the adapted compliance duty. -/
def referendumDisplayCompliance (law : Applicability)
    (nationalCommittee ensuresApplicableDisplayRulesFollowed : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧
    (nationalCommittee → ensuresApplicableDisplayRulesFollowed)

/-- Adapted s. 261. Poll notice copies go to the official delegates. -/
def referendumPollNoticeDistribution (law : Applicability)
    (postedAtReturningOfficerOffice copySentToEachOfficialDelegate : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧
    postedAtReturningOfficerOffice ∧ copySentToEachOfficialDelegate

/-- Adapted s. 262. The first paragraph's candidate and authorized local party
authority references are replaced by official delegate. -/
def firstPollingProvisionRecipient (law : Applicability) (role : RecipientRole) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ role = .officialDelegate

/-- Adapted s. 263. The replacement site in the text refers to 310 and 312–317. -/
def replacementPollingCrossReference (law : Applicability) (sectionNumber : Nat) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧
    (sectionNumber = 310 ∨ (312 ≤ sectionNumber ∧ sectionNumber ≤ 317))

/-- Adapted s. 270. The addressed class is each official delegate. -/
def furtherPollingProvisionRecipient (law : Applicability)
    (providedToEachOfficialDelegate : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ providedToEachOfficialDelegate

/-- Adapted s. 273. The first paragraph refers to the referendum and the third
uses the division containing the detention facility. -/
def detentionPollingDivision (law : Applicability) (proceeding : Proceeding)
    (divisionWithDetentionFacility relevantDivision : Nat) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ proceeding = .referendum ∧
    relevantDivision = divisionWithDetentionFacility

end QuebecLaw.Referendum.Appendix2RevisionAndPollingPlaces
