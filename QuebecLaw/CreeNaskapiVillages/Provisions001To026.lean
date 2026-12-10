namespace QuebecLaw.CreeNaskapiVillages.Provisions001To026

inductive Village where
  | whapmagoostui | chisasibi | waskaganish | wemindji | nemiscau | eastmain
  | waswanipi | mistissini | oujeBougoumou | kawawachikamach
  deriving DecidableEq

inductive ConstituentCommunity where
  | greatWhaleRiver | fortGeorgeCree | fortGeorgeInuit | rupertHouse | paintHills
  | nemiscau | eastmain | waswanipi | mistassini | oujeBougoumou | naskapi
  deriving DecidableEq

inductive VillageLandCategory where
  | categoryIB | specialCategoryIB | inuitCategoryI | categoryIBN
  deriving DecidableEq

/-- Sections 2 to 9.1. Communities forming the legal person of each village. -/
def constituentCommunities : Village → List ConstituentCommunity
  | .whapmagoostui => [.greatWhaleRiver]
  | .chisasibi => [.fortGeorgeCree, .fortGeorgeInuit]
  | .waskaganish => [.rupertHouse]
  | .wemindji => [.paintHills]
  | .nemiscau => [.nemiscau]
  | .eastmain => [.eastmain]
  | .waswanipi => [.waswanipi]
  | .mistissini => [.mistassini]
  | .oujeBougoumou => [.oujeBougoumou]
  | .kawawachikamach => [.naskapi]

/-- Sections 2 to 9.1. The categories must be verified as intended for
the appropriate constituent community. -/
def territoryCategories : Village → List VillageLandCategory
  | .whapmagoostui | .waskaganish | .eastmain => [.categoryIB, .specialCategoryIB]
  | .chisasibi => [.categoryIB, .specialCategoryIB, .inuitCategoryI]
  | .kawawachikamach => [.categoryIBN]
  | _ => [.categoryIB]

def villageHasCreeStatus (village : Village) : Prop :=
  village ≠ .kawawachikamach


/-- Section 1. Cross-referenced identity of Cree Nation Government. -/
def creeNationGovernmentIdentified
    (establishedUnderG1031 : Prop) : Prop :=
  establishedUnderG1031

/-- Section 2. Constitutes Whapmagoostui, with Great Whale River membership and Category IB and Special Category IB lands. -/
def whapmagoostuiConstituent
    (community : ConstituentCommunity) : Prop :=
  community ∈ constituentCommunities .whapmagoostui

/-- Section 3. Constitutes Chisasibi, with Fort George Cree and Inuit membership and corresponding Category IB, Special Category IB and Inuit Category I lands. -/
def chisasibiConstituent
    (community : ConstituentCommunity) : Prop :=
  community ∈ constituentCommunities .chisasibi

/-- Section 4. Constitutes Waskaganish, with Rupert House membership and Category IB and Special Category IB lands. -/
def waskaganishConstituent
    (community : ConstituentCommunity) : Prop :=
  community ∈ constituentCommunities .waskaganish

/-- Section 5. Constitutes Wemindji, with Paint Hills membership and Category IB lands. -/
def wemindjiConstituent
    (community : ConstituentCommunity) : Prop :=
  community ∈ constituentCommunities .wemindji

/-- Section 6. Constitutes Nemiscau, with corresponding community membership and Category IB lands. -/
def nemiscauConstituent
    (community : ConstituentCommunity) : Prop :=
  community ∈ constituentCommunities .nemiscau

/-- Section 7. Constitutes Eastmain, with corresponding community membership and Category IB and Special Category IB lands. -/
def eastmainConstituent
    (community : ConstituentCommunity) : Prop :=
  community ∈ constituentCommunities .eastmain

/-- Section 8. Constitutes Waswanipi, with corresponding community membership and Category IB lands. -/
def waswanipiConstituent
    (community : ConstituentCommunity) : Prop :=
  community ∈ constituentCommunities .waswanipi

/-- Section 9. Constitutes Mistissini, with Mistassini community membership and Category IB lands. -/
def mistissiniConstituent
    (community : ConstituentCommunity) : Prop :=
  community ∈ constituentCommunities .mistissini

/-- Section 9.0.1. Constitutes Oujé-Bougoumou, with corresponding community membership and Category IB lands. -/
def oujeBougoumouConstituent
    (community : ConstituentCommunity) : Prop :=
  community ∈ constituentCommunities .oujeBougoumou

/-- Section 9.1. Constitutes the Naskapi village of Kawawachikamach, with corresponding membership and Category IB-N lands. -/
def kawawachikamachConstituent
    (community : ConstituentCommunity) : Prop :=
  community ∈ constituentCommunities .kawawachikamach

/-- Section 9.2. Additional French name with village designation and toponym, or language equivalent. -/
def alternativeDesignationAuthorized
    (statutoryDescriptorAndToponym equivalentPermittedLanguageName : Prop) : Prop :=
  statutoryDescriptorAndToponym ∨ equivalentPermittedLanguageName

/-- Section 10. Existing municipal acts apply to added territory only after Council declaration. -/
def priorMunicipalActAppliesToAddedTerritory
    (appliedBeforeChange newTerritory declaredApplicableByCouncil : Prop) : Prop :=
  appliedBeforeChange ∧ newTerritory ∧ declaredApplicableByCouncil

/-- Section 11. Cree village territory excluded from regional government territory. -/
def excludedFromRegionalTerritory
    (territoryOfCreeVillage : Prop) : Prop :=
  territoryOfCreeVillage

/-- Section 12. Council request, advance notices, letters patent and continuity of rights. -/
def municipalNameChangeRequestCompliant
    (councilRequested gazetteSummaryPublishedAtLeastMonthBefore matchingLocalPublicNoticeInSamePeriod : Prop) : Prop :=
  councilRequested ∧ gazetteSummaryPublishedAtLeastMonthBefore ∧ matchingLocalPublicNoticeInSamePeriod

/-- Section 13. Municipal representation and administration vested in Council. -/
def councilRepresentsAndAdministers
    (municipalCouncilActing : Prop) : Prop :=
  municipalCouncilActing

/-- Section 14. Composition links to the corresponding band, Naskapi residence and Chisasibi supplemental member. -/
def ordinaryBandCouncillorSeats
    (memberOfCorrespondingBandCouncil naskapi villageLandsResidenceAtAppointment : Prop) : Prop :=
  memberOfCorrespondingBandCouncil ∧ (naskapi → villageLandsResidenceAtAppointment)

/-- Section 15. Community request and ministerial appointment when Council cannot be formed. -/
def provisionalAdministratorMayBeAppointed
    (councilCannotBeFormedUnder14 communityRequested ministerAppoints : Prop) : Prop :=
  councilCannotBeFormedUnder14 ∧ communityRequested ∧ ministerAppoints

/-- Section 16. Ordinary on-territory sitting, interim band location and occasional outside choice by prior resolution. -/
def councilSittingLocationCompliant
    (regularOnCoveredLandsByResolution unresolvedLocationUsesBandMeetingPlace occasionalOutsideLocationResolvedAtPriorMeeting : Prop) : Prop :=
  regularOnCoveredLandsByResolution ∨ unresolvedLocationUsesBandMeetingPlace ∨ occasionalOutsideLocationResolvedAtPriorMeeting

/-- Section 17. Council by-law with prior government approval for federal or band agreements. -/
def federalOrBandAgreementAuthorized
    (concernsExerciseOfMunicipalPowers canadaOrFederalBodyOrCreeOrNaskapiBand municipalBylaw priorQuebecGovernmentApproval : Prop) : Prop :=
  concernsExerciseOfMunicipalPowers ∧ canadaOrFederalBodyOrCreeOrNaskapiBand ∧ municipalBylaw ∧ priorQuebecGovernmentApproval

/-- Section 18. Minister-approved municipal by-law for covered public bodies with specific Kativik route. -/
def publicBodyAgreementAuthorized
    (concernsExerciseOfMunicipalPowers publicBodyOrCreeNationGovernment withKativik fromWhapmagoostuiOrNaskapi municipalBylaw priorMinisterApproval : Prop) : Prop :=
  concernsExerciseOfMunicipalPowers ∧ (publicBodyOrCreeNationGovernment ∨ (withKativik ∧ fromWhapmagoostuiOrNaskapi)) ∧ municipalBylaw ∧ priorMinisterApproval

/-- Section 19. Joint committee delegation under covered agreements and within their subject matter. -/
def jointCommitteeDelegationPermitted
    (section17Or18Agreement providesJointRepresentatives powersWithinAgreementSubject : Prop) : Prop :=
  section17Or18Agreement ∧ providesJointRepresentatives ∧ powersWithinAgreementSubject

/-- Section 20. Delegation to Cree Nation Government or Naskapi delegation to Kativik for covered service functions. -/
def municipalServiceDelegationAuthorized
    (toCreeNationGovernment toKativikByNaskapi municipalBylaw priorMinisterApproval coveredServiceFunction : Prop) : Prop :=
  (toCreeNationGovernment ∨ toKativikByNaskapi) ∧ municipalBylaw ∧ priorMinisterApproval ∧ coveredServiceFunction

/-- Section 21. Environmental by-law approval criteria and government approval commencement gate. -/
def environmentalBylawApprovalGate
    (coveredSubject stricterInGovernmentOpinion noRestrictionOnLawfulExternalDevelopmentInGovernmentOpinion : Prop) : Prop :=
  coveredSubject ∧ stricterInGovernmentOpinion ∧ noRestrictionOnLawfulExternalDevelopmentInGovernmentOpinion

/-- Section 22. Default historic Cities and Towns Act incorporation, subject to special legislation. -/
def historicCitiesAndTownsActApplies
    (frozenJune281978Provision displacedBySpecialLaw : Prop) : Prop :=
  frozenJune281978Provision ∧ ¬ displacedBySpecialLaw

/-- Section 23. Order commencement after tabling with cancellation-motion exception, plus timing helpers. -/
def municipalOrderCommencementGate
    (properTabling timelyCancellationMotion : Prop) (sittingDaysFollowingTabling : Nat) : Prop :=
  properTabling ∧ ¬ timelyCancellationMotion ∧ 15 ≤ sittingDaysFollowingTabling

/-- Section 12. The new name applies when the published letters patent take effect.
The original legal person and rights continue through the name change. -/
def newMunicipalNameApplies (governmentGrantedLettersPatent ministerPublishedWithNotice
    lettersPatentInForce : Prop) : Prop :=
  governmentGrantedLettersPatent ∧ ministerPublishedWithNotice ∧ lettersPatentInForce

/-- Section 14. Chisasibi adds an adult nominee when the ordinary process has not
produced a Fort George Inuit councillor. -/
def chisasibiAdditionalCouncillorCompliant (alreadyHasFortGeorgeInuitCouncillor
    chosenAdultInuitNominee chosenByAdultVillageMembers : Prop) (nomineeCount : Nat) : Prop :=
  ¬ alreadyHasFortGeorgeInuitCouncillor →
    chosenAdultInuitNominee ∧ chosenByAdultVillageMembers ∧ 2 ≤ nomineeCount

/-- Section 21. The approval criteria and the grant of approval are separate. -/
def environmentalBylawCommencementGate (governmentApproved : Prop) : Prop :=
  governmentApproved

/-- Section 23(3). Calendar days are counted from adoption or the next opening
or resumption, as applicable. -/
def municipalOrderTablingTimely (elapsedCalendarDays : Nat) : Prop :=
  elapsedCalendarDays ≤ 15

/-- Section 23(4). Motion must be presented before the tenth sitting day. -/
def municipalOrderCancellationMotionTimely (sittingDay : Nat) : Prop :=
  0 < sittingDay ∧ sittingDay < 10

end QuebecLaw.CreeNaskapiVillages.Provisions001To026
