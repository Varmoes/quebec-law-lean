namespace QuebecLaw.CreeNationGovernment.Provisions001To037

/-- Section 1. Category I and II geographic scope and incorporated Oujé-Bougoumou band classification. -/
def categoryIOrIILandUnderAct
    (titleIIIParcelSouthOf55th transferredCategoryIOfWhapmagoostui : Prop) : Prop :=
  titleIIIParcelSouthOf55th ∨ transferredCategoryIOfWhapmagoostui

/-- Section 2. Statutory public-interest legal person and its French, Cree and English designations. -/
def creeNationGovernmentEstablished
    (entityEstablishedBySection2 : Prop) : Prop :=
  entityEstablishedBySection2

/-- Section 3. Membership limited to Crees of the communities and Cree villages. -/
def governmentMember
    (creeOfCommunity creeVillageEntity : Prop) : Prop :=
  creeOfCommunity ∨ creeVillageEntity

/-- Section 4. Legal personality and nonprofit form without share capital or pecuniary member gain. -/
def organizationalFormCompliant
    (legalPerson nonProfit noShareCapital noMemberPecuniaryGain : Prop) : Prop :=
  legalPerson ∧ nonProfit ∧ noShareCapital ∧ noMemberPecuniaryGain

/-- Section 5. Head office designation and move require a Category I location, by-law and Gazette notice. -/
def headOfficeDesignationCompliant
    (withinCategoryI designatedByCouncilBylaw noticePublishedInGazette : Prop) : Prop :=
  withinCategoryI ∧ designatedByCouncilBylaw ∧ noticePublishedInGazette

/-- Section 6. Requested Category I programs and services, and agreement or statute-based consent for James Bay Crees. -/
def categoryIProgramWithinObjects
    (requestedByCreeVillageOrBand withinCategoryI programEstablishedByOrForRequester : Prop) : Prop :=
  requestedByCreeVillageOrBand ∧ withinCategoryI ∧ programEstablishedByOrForRequester

/-- Section 6.1. Affirmation over Category II territory for statutory municipal fields. -/
def categoryIIJurisdictionCanBeAffirmed
    (categoryIILand fieldAssignedByActToLocalOrRegionalMunicipality : Prop) : Prop :=
  categoryIILand ∧ fieldAssignedByActToLocalOrRegionalMunicipality

/-- Section 6.2. Resolution contents, ministerial distribution and publication-based effective date. -/
def affirmationResolutionCompliant
    (identifiesField describesTerritory authenticatedCopySentToMunicipalAffairsAndOtherResponsibleMinisters : Prop) : Prop :=
  identifiesField ∧ describesTerritory ∧ authenticatedCopySentToMunicipalAffairsAndOtherResponsibleMinisters

/-- Section 6.3. Agreement with Québec for affirmed jurisdiction, effective-date clause and publication. -/
def adaptationAgreementPublicationCompliant
    (agreementWithQuebec coversAffirmedJurisdiction specifiesCommencement publishedAgreementAndNoticeInGazette : Prop) : Prop :=
  agreementWithQuebec ∧ coversAffirmedJurisdiction ∧ specifiesCommencement ∧ publishedAgreementAndNoticeInGazette

/-- Section 6.4. Adapted sections 79.2–79.14 and consulted, Québec-approved planning directions. -/
def affirmedPlanningProcessCompliant
    (affirmedCoveredPlanningJurisdiction usedAdaptedStatutoryProcess consistencyWithDirectionsApprovedByQuebec consultationOfCreeCommunities : Prop) : Prop :=
  affirmedCoveredPlanningJurisdiction → usedAdaptedStatutoryProcess ∧ consistencyWithDirectionsApprovedByQuebec ∧ consultationOfCreeCommunities

/-- Section 6.5. Powers to perform agreements with covered Québec counterparties or exempt or authorized federal agreements. -/
def agreementPerformancePowersApply
    (partyToAgreement powersNeededForObligations quebecPublicCounterparty canadaPublicCounterparty exemptFromM30 priorM30Authorization : Prop) : Prop :=
  partyToAgreement ∧ powersNeededForObligations ∧ (quebecPublicCounterparty ∨ (canadaPublicCounterparty ∧ (exemptFromM30 ∨ priorM30Authorization)))

/-- Section 7. Personal adult voting right excludes proxies. -/
def memberMayVote
    (individualMember adult votesInPerson byProxy : Prop) : Prop :=
  individualMember ∧ adult ∧ votesInPerson ∧ ¬ byProxy

/-- Section 8. Annual summer meeting fixed by Council resolution in Québec. -/
def annualMeetingCompliant
    (heldInSummer placeInQuebec dayHourAndPlaceFixedByCouncilResolution : Prop) : Prop :=
  heldInSummer ∧ placeInQuebec ∧ dayHourAndPlaceFixedByCouncilResolution

/-- Section 9. Mandatory special meeting on written request from 45 or more adults specifying objects. -/
def requestedSpecialMeetingRequired
    (adultRequesters : Nat) (writtenRequest includesObjects : Prop) : Prop :=
  45 ≤ adultRequesters ∧ writtenRequest ∧ includesObjects

/-- Section 10. Written and posted notices both require at least 15 days and specified content. -/
def annualMeetingNoticeCompliant
    (writtenGivenOrMailedToAdultMembers prominentlyPostedInCategoryIOfEachCommunity specifiesTimePlaceAndBusiness : Prop) (deliveryLeadDays postingLeadDays : Nat) : Prop :=
  writtenGivenOrMailedToAdultMembers ∧ prominentlyPostedInCategoryIOfEachCommunity ∧ specifiesTimePlaceAndBusiness ∧ 15 ≤ deliveryLeadDays ∧ 15 ≤ postingLeadDays

/-- Section 11. Notice follows calling authority, with verbal route limited to exceptional circumstances. -/
def specialMeetingNoticeCompliant
    (givenToAdultMembers asCallerPrescribed written exceptionalCircumstances writtenNoticeContents compliantVerbalCommunicationAndPosting : Prop) : Prop :=
  givenToAdultMembers ∧ asCallerPrescribed ∧ (written → writtenNoticeContents) ∧ (¬ written → exceptionalCircumstances ∧ compliantVerbalCommunicationAndPosting)

/-- Section 12. Chair, fallback vice-chair, and ultimate Council-appointed member. -/
def meetingPresiderAuthorized
    (chairCanAct viceChairCanAct actorIsChair actorIsViceChair councilAppointedMember : Prop) : Prop :=
  (chairCanAct ∧ actorIsChair) ∨ (¬ chairCanAct ∧ viceChairCanAct ∧ actorIsViceChair) ∨ (¬ chairCanAct ∧ ¬ viceChairCanAct ∧ councilAppointedMember)

/-- Section 13. At least 45 adults and representation of a majority of Cree communities. -/
def generalMeetingQuorum
    (adultMembers communitiesRepresented totalCommunities : Nat) : Prop :=
  45 ≤ adultMembers ∧ communitiesRepresented ≤ totalCommunities ∧ totalCommunities < 2 * communitiesRepresented

/-- Section 14. Permits adjournment without quorum subject to rescheduling and verbal notice. -/
def noQuorumAdjournmentCompliant
    (lacksQuorum adjourned presiderFixesNewDetails secretaryGivesProperVerbalNotice : Prop) : Prop :=
  lacksQuorum ∧ adjourned → presiderFixesNewDetails ∧ secretaryGivesProperVerbalNotice

/-- Section 15. Strict majority vote. -/
def decisionWinsMajority
    (votesFor votesCast : Nat) : Prop :=
  votesFor ≤ votesCast ∧ votesCast < 2 * votesFor

/-- Section 16. Five adult attendees can demand secret ballot, even after a show of hands. -/
def secretBallotRequired
    (adultMembersPresentDemanding : Nat) : Prop :=
  5 ≤ adultMembersPresentDemanding

/-- Section 17. Required secret ballot follows Council by-law. -/
def secretBallotCompliant
    (secretBallotRequired compliesWithCouncilBylaw : Prop) : Prop :=
  secretBallotRequired → compliesWithCouncilBylaw

/-- Section 18. Tie-breaking vote is additional to ordinary voting entitlement. -/
def castingVoteAvailable
    (meetingChair tiedVote : Prop) : Prop :=
  meetingChair ∧ tiedVote

/-- Section 19. Accepting scrutineer appointment removes voting entitlement at that meeting. -/
def scrutineerDisqualifiedFromVoting
    (appointedByMeetingChair votingMember acceptedAppointment : Prop) : Prop :=
  appointedByMeetingChair ∧ votingMember ∧ acceptedAppointment

/-- Section 20. Core audit, financial and two activity-report duties at annual meeting. -/
def annualMeetingBusinessCompliant
    (auditorsAppointed financesAndAuditExamined councilReportConsidered compensationBoardReportConsidered : Prop) : Prop :=
  auditorsAppointed ∧ financesAndAuditExamined ∧ councilReportConsidered ∧ compensationBoardReportConsidered

/-- Section 21. Selected members may receive expenses with equal allocation across villages. -/
def selectedMemberExpensesMayBeDefrayed
    (chosenByVillageCouncil equalNumbersPerVillage : Prop) : Prop :=
  chosenByVillageCouncil ∧ equalNumbersPerVillage

/-- Section 22. Residual exercise of powers by Council. -/
def councilExercisesGovernmentPower
    (exclusiveToCompensationBoard exclusiveToExecutiveCommittee : Prop) : Prop :=
  ¬ exclusiveToCompensationBoard ∧ ¬ exclusiveToExecutiveCommittee

/-- Section 23. Composition and leadership and representative term lengths. -/
def councilCompositionCompliant
    (chair viceChair mayorAndOneRepresentativeOfEachVillage : Prop) : Prop :=
  chair ∧ viceChair ∧ mayorAndOneRepresentativeOfEachVillage

/-- Section 24. Secret ballot and qualifications plus representative-election and notice conditions. -/
def villageRepresentativeElectionCompliant
    (eligibleAdultVillageMember secretBallot applicableVillageBylaw returningOfficerSupervises : Prop) (pollingNoticeDays : Nat) : Prop :=
  eligibleAdultVillageMember ∧ secretBallot ∧ applicableVillageBylaw ∧ returningOfficerSupervises ∧ 30 ≤ pollingNoticeDays

/-- Section 26. Runoff after first-ballot failure, top eligible candidates and 30-day limit. -/
def runoffCompliant
    (noFirstBallotAbsoluteMajority twoTopNonwithdrawnCandidates atTimeSetByReturningOfficer : Prop) (elapsedDays : Nat) : Prop :=
  noFirstBallotAbsoluteMajority ∧ twoTopNonwithdrawnCandidates ∧ atTimeSetByReturningOfficer ∧ 0 < elapsedDays ∧ elapsedDays ≤ 30

/-- Section 27. Statutory replacement and 60-day election routes for less and more than one year. -/
def appointedVacancyReplacementAvailable
    (correctStatutoryReplacementRoute strictlyLessThanYearRemaining : Prop) : Prop :=
  correctStatutoryReplacementRoute ∧ strictlyLessThanYearRemaining

/-- Section 28. Council mayoral vacancy filled by replacement on village council. -/
def mayoralSeatReplacementMatches
    (replacesMayorOnVillageCouncil : Prop) : Prop :=
  replacesMayorOnVillageCouncil

/-- Section 29. Council appoints specified officers and fixes duties and pay. -/
def officerAppointmentsCompliant
    (secretary generalManager treasurer councilDeterminesFunctionsAndPay : Prop) : Prop :=
  secretary ∧ generalManager ∧ treasurer ∧ councilDeterminesFunctionsAndPay

/-- Section 30. Council creates departments or services by by-law. -/
def councilDepartmentCreationCompliant
    (establishedDepartmentOrService establishedByBylaw : Prop) : Prop :=
  establishedDepartmentOrService → establishedByBylaw

/-- Section 31. Council committees, appointment from membership and authorized functions. -/
def committeeAssignmentCompliant
    (memberAppointedDuringPleasure supervisesDepartments orFunctionAssignedByBylawOrResolution : Prop) : Prop :=
  memberAppointedDuringPleasure ∧ (supervisesDepartments ∨ orFunctionAssignedByBylawOrResolution)

/-- Section 32. Chair or fallback vice-chair is ex officio voting member of section 31 committees. -/
def committeeExOfficioVotingMember
    (committeeUnder31 chairUnavailable actorIsChair actorIsViceChair : Prop) : Prop :=
  committeeUnder31 ∧ ((¬ chairUnavailable ∧ actorIsChair) ∨ (chairUnavailable ∧ actorIsViceChair))

/-- Sections 1 and 2. Recognized names in the three statutory languages. -/
inductive DesignationLanguage where
  | french | cree | english

def governmentDesignation : DesignationLanguage → String
  | .french => "Gouvernement de la nation crie"
  | .cree => "Eeyou Tapayatachesoo"
  | .english => "Cree Nation Government"

def incorporatedOujeBougoumouIncludedAsBand (constitutedUnderAgreementNineZeroThreeA :
    Prop) : Prop :=
  constitutedUnderAgreementNineZeroThreeA

/-- Section 6(b). Consent on behalf of James Bay Crees when required by the Agreement or an Act. -/
def governmentCanGiveRequiredConsent (consentOnBehalfOfJamesBayCrees
    requiredUnderAgreementOrAct : Prop) : Prop :=
  consentOnBehalfOfJamesBayCrees ∧ requiredUnderAgreementOrAct

/-- Section 6.2. A later effective date must be agreed and specified in the published notice. -/
def affirmationEffectiveDate (publicationDay effectiveDay : Nat)
    (laterDateAgreedAndStatedInNotice : Prop) : Prop :=
  (effectiveDay = publicationDay ∧ ¬ laterDateAgreedAndStatedInNotice) ∨
    (publicationDay < effectiveDay ∧ laterDateAgreedAndStatedInNotice)

/-- Section 21. No remuneration for mere attendance. -/
def generalMeetingAttendanceRemunerationProhibited (paymentForMemberAttendance : Prop) : Prop :=
  paymentForMemberAttendance

def divisionEightMayFundMeetingExpenses (eligibleExpenses agendaIncludesCompensation : Prop) : Prop :=
  eligibleExpenses ∧ agendaIncludesCompensation

inductive LeadershipOffice where
  | chair | viceChair | villageRepresentative

/-- Section 23. Mayoral membership instead tracks the underlying mayoral term. -/
def leadershipTermYears : LeadershipOffice → Nat
  | .chair | .viceChair => 4
  | .villageRepresentative => 3

/-- Section 27. The supplied calendar comparison uses the original term's expiry. -/
def vacancyElectionCompliant (strictlyMoreThanYearRemaining heldElection
    endsOnOriginalTermExpiry : Prop) (daysAfterVacancy : Nat) : Prop :=
  strictlyMoreThanYearRemaining → heldElection ∧ daysAfterVacancy ≤ 60 ∧ endsOnOriginalTermExpiry

end QuebecLaw.CreeNationGovernment.Provisions001To037
