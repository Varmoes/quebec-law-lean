import QuebecLaw.MunicipalElections.Schedules

namespace QuebecLaw.MunicipalElections.Provisions1041To1080

/-- E-2.2, s. 860. Repeal to Schedule I's specified extent. Table entries and version details are tracked in the schedules topic. -/
def municipalLegislationRepealedToScheduledExtent (withinVerifiedScheduleIEntry : Prop) : Prop := Schedules.scheduleIRepealApplies withinVerifiedScheduleIEntry

/-- E-2.2, s. 861. Inoperability to the extent of inconsistency and historical date gate. Instrument classes and findings remain open. -/
def pre1988InstrumentInoperativeToExtentOfConflict (instrumentInForceOn19871231 extentInconsistentWithAct : Prop) : Prop := instrumentInForceOn19871231 ∧ extentInconsistentWithAct

/-- E-2.2, s. 862. Preservation of prior inoperability regardless of inconsistency with E-2.2. Historical C-19 §2 assessment remains open. -/
def previouslyInoperativeCharterProvisionRemainsInoperative (charterProvisionInoperativeOn19871231UnderListedC19Paragraph : Prop) : Prop := charterProvisionInoperativeOn19871231UnderListedC19Paragraph

/-- E-2.2, s. 863. Covered approvals refer to Title II and its voter criteria despite terminology differences. Identifying qualified voters remains open. -/
def approvalReferenceReadAsTitleII (generalLawOrSpecialAct requiresQualifiedVoterApprovalOfMunicipalMeasure : Prop) : Prop := generalLawOrSpecialAct ∧ requiresQualifiedVoterApprovalOfMunicipalMeasure

/-- E-2.2, s. 864. Threshold-triggered poll without registration. Adapted count rules, legal persons and qualifying reference date remain open. -/
def thresholdTriggersReferendumWithoutRegistration (coveredPriorApplicationRule countLimitedToEligibleReferendumVoters requiredApplicationCountReached : Prop) : Prop := coveredPriorApplicationRule ∧ countLimitedToEligibleReferendumVoters ∧ requiredApplicationCountReached

/-- E-2.2, s. 865. Reference redirection when an E-2.2 counterpart exists. Concordance remains external. -/
def referenceRedirectedToCorrespondingProvision (generalLawOrSpecialActReference formerProvisionReplacedOrRepealed correspondingProvisionExists : Prop) : Prop := generalLawOrSpecialActReference ∧ formerProvisionReplacedOrRepealed ∧ correspondingProvisionExists

/-- E-2.2, s. 866. Continuity for incumbents until term ends. Historical holdings and term dates remain external. -/
def legacyCouncilMemberRemainsInOffice (heldOfficeOn19871231 termNotEndedUnderAct : Prop) : Prop := heldOfficeOn19871231 ∧ termNotEndedUnderAct

/-- E-2.2, s. 867. Passage and transmission by September 30, approval and effectiveness by December 31, 1987. Historical eligibility, certification and election cycle remain external. -/
def staggeredElectionBylawTimingGate (eligibleCodeMunicipality ministerApproved : Prop) (passedDate transmittedDate effectiveDate : Nat) : Prop := eligibleCodeMunicipality ∧ ministerApproved ∧ passedDate ≤ 19870930 ∧ transmittedDate ≤ 19870930 ∧ effectiveDate ≤ 19871231

/-- E-2.2, s. 868. All council seats open initially under staggered-election bylaw. Subsequent half-seat rotation, lottery timing and reelection remain open. -/
def allSeatsOpenAtInitialRegularElection (section867BylawInForceOn19871231 section869Election : Prop) : Prop := section867BylawInForceOn19871231 ∧ section869Election

/-- E-2.2, s. 869. First regular election date rule. Observed versus statutory periodicity, term changes and §869.1 remain separate. -/
def initialRegularElectionUsesFirstSundayNovember (qualifyingTransitionYear firstSundayOfNovember : Prop) : Prop := qualifyingTransitionYear ∧ firstSundayOfNovember

/-- E-2.2, s. 869.1. Earlier fixed-date councillor election trigger. Date and legislative adaptations remain open. -/
def priorYearCouncillorElectionRequired (needsFixedDateCouncillorElectionUnder1987Law yearPrecedesSection869Year : Prop) : Prop := needsFixedDateCouncillorElectionUnder1987Law ∧ yearPrecedesSection869Year

/-- E-2.2, s. 870. Continuity of district and council configuration until lawful change. Historical geometry and offices remain external. -/
def legacyDistrictsAndCouncilCompositionPreserved (at19871231Configuration lawfulChangeMade : Prop) : Prop := at19871231Configuration ∧ ¬ lawfulChangeMade

/-- E-2.2, s. 871. Deferral for historically undivided municipality with fewer than six councillor offices. Date and council composition remain external. -/
def section44DeferredUntilFirstRegularElection (undividedOn19871231 : Prop) (councillorOffices : Nat) (section869ElectionReached : Prop) : Prop := undividedOn19871231 ∧ councillorOffices < 6 ∧ ¬ section869ElectionReached

/-- E-2.2, s. 872. Preserves concurrent offices under specified disqualification rules. Timely renewals and cessation remain externally classified. -/
def legacyConcurrentOfficesProtected (lawfullyHeldBothOn19871231 pluralityContinues : Prop) : Prop := lawfullyHeldBothOn19871231 ∧ pluralityContinues

/-- E-2.2, s. 873. Transition protection from §300 paragraphs 1–2 for otherwise qualifying incumbent. Original and later eligibility proof remains external. -/
def legacyIncumbentEligibilityProtection (inOfficeOn19871231 duringThenCurrentTerm ineligibleUnderFormerLaw : Prop) : Prop := inOfficeOn19871231 ∧ duringThenCurrentTerm ∧ ¬ ineligibleUnderFormerLaw

/-- E-2.2, s. 874. End of covered term on final disqualification judgment unless already ended. Covered legacy date and §318 criteria remain external. -/
def legacyDisqualifiedTermEndsAtJudgmentFinality (coveredLegacyIncumbent judgmentFinal endedEarlierForOtherReason : Prop) : Prop := coveredLegacyIncumbent ∧ judgmentFinal ∧ ¬ endedEarlierForOtherReason

/-- E-2.2, s. 875. Removed disqualification ground permitted only for proceedings brought before January 1, 1988. Pleadings and calendar facts remain external. -/
def discontinuedDisqualificationGroundMayBeInvoked (groundCeasedUnderAct : Prop) (proceedingsFiledDate : Nat) : Prop := groundCeasedUnderAct ∧ proceedingsFiledDate < 19880101

/-- E-2.2, s. 876. Interim replacement of elector list with valuation-roll schedule. Historical version and preparation event remain external. -/
def valuationRollScheduleSubstitutesForElectorList (municipalCodeMunicipality electorListPrepared : Prop) : Prop := municipalCodeMunicipality ∧ ¬ electorListPrepared

end QuebecLaw.MunicipalElections.Provisions1041To1080
