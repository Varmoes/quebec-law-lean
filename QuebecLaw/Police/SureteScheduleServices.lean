namespace QuebecLaw.Police.SureteScheduleServices

/-- Schedule C requires basic services prescribed under section 81 in covered territories. -/
def prescribedBasicServicesRequired (territoryCovered servicePrescribed : Bool) : Bool :=
  territoryCovered && servicePrescribed

inductive AgreementParty where
  | localMunicipality | regionalCountyMunicipality

inductive ElectedCommitteeCandidate where
  | councilMemberOfParty | councilMemberOfCoveredMunicipality | electedWarden | other

/-- A regional agreement includes the prescribed elected warden where applicable. -/
def candidateEligible (party : AgreementParty) (candidate : ElectedCommitteeCandidate)
    (electedUnderSection210_29_2 : Bool) : Bool :=
  match party, candidate with
  | .localMunicipality, .councilMemberOfParty => true
  | .regionalCountyMunicipality, .councilMemberOfCoveredMunicipality => true
  | .regionalCountyMunicipality, .electedWarden => electedUnderSection210_29_2
  | _, _ => false

def committeeCompositionComplies (eligibleMunicipalMembers sureteRepresentatives : Nat)
    (includesStationHead representativesHaveVote : Bool) : Bool :=
  eligibleMunicipalMembers == 4 && sureteRepresentatives == 2 &&
    includesStationHead && !representativesHaveVote

def ministerMayDesignateMunicipalMembers (municipalityFailedToDesignate : Bool) : Bool :=
  municipalityFailedToDesignate

def committeeMayExamineAndRecommend (pertainsToProvisionOfPoliceServices : Bool) : Bool :=
  pertainsToProvisionOfPoliceServices

end QuebecLaw.Police.SureteScheduleServices
