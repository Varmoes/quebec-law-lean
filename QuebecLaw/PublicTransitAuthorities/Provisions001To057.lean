namespace QuebecLaw.PublicTransitAuthorities.Provisions001To057


/-- Section 1. Listed authorities are public-interest legal persons. -/
def constitutedTransitAuthority
    (listedInSection1 : Prop) : Prop :=
  listedInSection1

/-- Section 2. Head office within jurisdiction with Gazette notice and another publicly accessible local means. -/
def headOfficeNoticeGate
    (inJurisdiction gazetteNotice publicLocalAccessMeans : Prop) : Prop :=
  inJurisdiction ∧ gazetteNotice ∧ publicLocalAccessMeans

/-- Section 3. Outside-area mobility services only to extent authorized legislatively. -/
def outsideAreaMobilityAuthority
    (sharedTransportation enabledByLegislativeProvision : Prop) : Prop :=
  sharedTransportation ∧ enabledByLegislativeProvision

/-- Section 4. Two expressly named modes within required passenger transportation operation. -/
def qualifyingServiceMode
    (publicBusService qualifiedAutomobileService : Prop) : Prop :=
  publicBusService ∨ qualifiedAutomobileService

/-- Section 4.1. Government-authorized disposal of surplus project immovable for adjacent development, subject to conditions. -/
def ancillaryLandSaleGate
    (relatedToSharedInfrastructure promotesNearbyDevelopment governmentAuthorizes conditionsMet acquiredForProject noLongerIntendedForUse : Prop) : Prop :=
  relatedToSharedInfrastructure ∧ promotesNearbyDevelopment ∧ governmentAuthorizes ∧ conditionsMet ∧ acquiredForProject ∧ noLongerIntendedForUse

/-- Section 5. Classifies four listed specialized services. -/
def namedSpecializedService
    (adaptedMobility schoolStudent charter guidedTour : Prop) : Prop :=
  adaptedMobility ∨ schoolStudent ∨ charter ∨ guidedTour

/-- Section 6. General board range of seven to nine directors. -/
def ordinaryBoardSize
    (members : Nat) : Prop :=
  7 ≤ members ∧ members ≤ 9

/-- Section 7. Direct E-2.2 cross-reference covers sections 304 to 307 adapted to directors. -/
def municipalElectionRulesImported
    (boardDirector : Prop) (sectionNumber : Nat) : Prop :=
  boardDirector ∧ 304 ≤ sectionNumber ∧ sectionNumber ≤ 307

/-- Section 8. Montréal size, council route and three user representatives, including one under 35 among general-service users. -/
def montrealBoardComposition
    (members councilRouteMembers : Nat) (twoGeneralUsers oneAdaptedUser oneGeneralUserUnder35 appointedByAgglomerationCouncil : Prop) : Prop :=
  7 ≤ members ∧ members ≤ 10 ∧ councilRouteMembers ≤ 7 ∧ members = councilRouteMembers + 3 ∧ twoGeneralUsers ∧ oneAdaptedUser ∧ oneGeneralUserUnder35 ∧ appointedByAgglomerationCouncil

/-- Section 9. Québec's twelve seats split nine council and three resident-route seats. -/
def quebecBoardComposition
    (councilRouteMembers residentRouteMembers : Nat) (twoGeneralUsers oneAdaptedUser designatedByAgglomerationCouncil : Prop) : Prop :=
  councilRouteMembers = 9 ∧ residentRouteMembers = 3 ∧ twoGeneralUsers ∧ oneAdaptedUser ∧ designatedByAgglomerationCouncil

/-- Section 10. Gatineau board includes two resident users in specified categories. -/
def gatineauUserSeatGate
    (residentGeneralUser residentAdaptedUser : Prop) : Prop :=
  residentGeneralUser ∧ residentAdaptedUser

/-- Section 11. Longueuil board includes six central regular councillors and territorial/user composition and youth conditions. -/
def longueuilBoardSeatGate
    (centralCouncilSeats combinedSeats : Nat) (generalUser adaptedUser usersFromDifferentRequiredTerritories oneUserUnder35 : Prop) : Prop :=
  centralCouncilSeats = 6 ∧ combinedSeats = 12 ∧ generalUser ∧ adaptedUser ∧ usersFromDifferentRequiredTerritories ∧ oneUserUnder35

/-- Section 12. Lévis board includes two resident users in specified categories. -/
def levisUserSeatGate
    (residentGeneralUser residentAdaptedUser : Prop) : Prop :=
  residentGeneralUser ∧ residentAdaptedUser

/-- Section 13. Laval board includes two resident users in specified categories. -/
def lavalUserSeatGate
    (residentGeneralUser residentAdaptedUser : Prop) : Prop :=
  residentGeneralUser ∧ residentAdaptedUser

/-- Section 14. Trois-Rivières board includes two resident users in specified categories. -/
def troisRivieresUserSeatGate
    (residentGeneralUser residentAdaptedUser : Prop) : Prop :=
  residentGeneralUser ∧ residentAdaptedUser

/-- Section 15. Saguenay board includes two resident users in specified categories. -/
def saguenayUserSeatGate
    (residentGeneralUser residentAdaptedUser : Prop) : Prop :=
  residentGeneralUser ∧ residentAdaptedUser

/-- Section 16. Sherbrooke board includes two resident users in specified categories. -/
def sherbrookeUserSeatGate
    (residentGeneralUser residentAdaptedUser : Prop) : Prop :=
  residentGeneralUser ∧ residentAdaptedUser

/-- Section 16.1. Deeming rule for Montréal and Sherbrooke elected borough councillors for identified sections. -/
def boroughCouncillorDeemedCityCouncilMember
    (electedBoroughCouncillor forMontrealSection8OrSherbrookeSection16 : Prop) : Prop :=
  electedBoroughCouncillor ∧ forMontrealSection8OrSherbrookeSection16

/-- Section 16.2. City may use qualifying independent rather than council member. -/
def independentMemberAlternative
    (cityDesignatesWithin8Through16 cityConsidersIndependentUnderG1_02 : Prop) : Prop :=
  cityDesignatesWithin8Through16 ∧ cityConsidersIndependentUnderG1_02

/-- Section 17. Member may attend only after secretary receives designation resolution copy. -/
def directorMeetingAttendanceGate
    (secretaryReceivedDesignationResolutionCopy : Prop) : Prop :=
  secretaryReceivedDesignationResolutionCopy

/-- Section 18. Four-year maximum initial/renewed term, renewable. -/
def directorTermGate
    (termYears : Nat) : Prop :=
  termYears ≤ 4

/-- Section 19. Two consecutive absences ordinarily end term at third meeting, subject to excuse, discretionary retention and protected absence. -/
def absenceTerminationGate
    (missedTwoConsecutive closeOfThirdMeeting unexcused noDiscretionaryRetention protectedPregnancyBirthOrAdoption : Prop) : Prop :=
  missedTwoConsecutive ∧ closeOfThirdMeeting ∧ unexcused ∧ noDiscretionaryRetention ∧ ¬ protectedPregnancyBirthOrAdoption

/-- Section 20. City revocation creates vacancy that day. -/
def revocationVacancyDate
    (cityRevokes : Prop) (revocationDate vacancyDate : Nat) : Prop :=
  cityRevokes ∧ vacancyDate = revocationDate

/-- Section 21. Designation within sixty days and no longer than replaced member's term. -/
def successorDesignationGate
    (daysSinceVacancy successorTerm priorTerm : Nat) : Prop :=
  daysSinceVacancy ≤ 60 ∧ successorTerm ≤ priorTerm

/-- Section 22. Chair and vice-chair remain beyond expiry unless resigned or replaced/reappointed. -/
def officerHoldoverGate
    (termExpired resigned replacedOrReappointed : Prop) : Prop :=
  termExpired ∧ ¬ resigned ∧ ¬ replacedOrReappointed

/-- Section 23. Chair presides and preserves decorum and proper management. -/
def chairMeetingFunctions
    (presides keepsOrder ensuresProperConduct : Prop) : Prop :=
  presides ∧ keepsOrder ∧ ensuresProperConduct

/-- Section 24. Vice-chair may preside on request or replace chair in qualifying inability or absence. -/
def viceChairPresidingGate
    (chairRequests chairAbsentOrUnable internalBylawPermits : Prop) : Prop :=
  chairRequests ∨ (chairAbsentOrUnable ∧ internalBylawPermits)

/-- Section 25. Board may meet anywhere in jurisdiction. -/
def boardMeetingLocationGate
    (withinTransitAuthorityJurisdiction : Prop) : Prop :=
  withinTransitAuthorityJurisdiction

/-- Section 26. At least ten regular meetings annually. -/
def annualRegularMeetingCount
    (count : Nat) : Prop :=
  10 ≤ count

/-- Section 27. Secretary uses authorized means to send notice and agenda at least 72 hours before meeting. -/
def regularMeetingConvocationGate
    (secretarySendsNoticeAndAgenda toAllMembers meansAuthorizedByBylaw : Prop) (hoursBefore : Nat) : Prop :=
  secretarySendsNoticeAndAgenda ∧ toAllMembers ∧ meansAuthorizedByBylaw ∧ 72 ≤ hoursBefore

/-- Section 28. Written request by chair, director general or three members triggers special meeting. -/
def specialMeetingRequestGate
    (written chairOrDirectorGeneralRequests : Prop) (memberRequesters : Nat) : Prop :=
  written ∧ (chairOrDirectorGeneralRequests ∨ 3 ≤ memberRequesters)

/-- Section 29. Board meetings are public. -/
def meetingsMustBePublic
    (boardMeeting : Prop) : Prop :=
  boardMeeting

/-- Section 30. Eligible agenda referrals within by-law time from chair, director general or three members. -/
def agendaReferralGate
    (withinBylawDeadline chairOrDirectorGeneralRefers : Prop) (memberReferrers : Nat) : Prop :=
  withinBylawDeadline ∧ (chairOrDirectorGeneralRefers ∨ 3 ≤ memberReferrers)

/-- Section 31. First-agenda request needs 250 resident signatures and at least 15 days' delivery lead. -/
def residentAgendaRequestGate
    (deliveredToSecretary : Prop) (residentSignatures daysBeforeMeeting : Nat) : Prop :=
  deliveredToSecretary ∧ 250 ≤ residentSignatures ∧ 15 ≤ daysBeforeMeeting

/-- Section 32. Minimum one hour unless all matters dealt with. -/
def questionPeriodMinimumGate
    (minutes : Nat) (allMattersDealtWith : Prop) : Prop :=
  60 ≤ minutes ∨ allMattersDealtWith

/-- Section 33. Secretary publishes regular meeting notice at least five days before meeting. -/
def regularMeetingPublicNoticeGate
    (secretaryPublishesPublicNotice : Prop) (daysLead : Nat) : Prop :=
  secretaryPublishesPublicNotice ∧ 5 ≤ daysLead

/-- Section 34. Quorum is strict majority of members. -/
def boardMeetingQuorum
    (present members : Nat) : Prop :=
  present ≤ members ∧ members < 2 * present

/-- Section 35. Member votes on each matter unless disqualified. -/
def directorVotingDuty
    (eligibleDirector matterPutToVote disqualified : Prop) : Prop :=
  eligibleDirector ∧ matterPutToVote ∧ ¬ disqualified

/-- Section 36. Decision requires majority of votes cast. -/
def majorityDecisionGate
    (favorable cast : Nat) : Prop :=
  favorable ≤ cast ∧ cast < 2 * favorable

/-- Section 37. Remote participation requires real-time mutual audio/video and Québec or bordering province. Separate majority-recording trigger. -/
def remoteMeetingParticipationGate
    (realTimeVisualAndAudio memberInQuebecOrBorderingProvince : Prop) : Prop :=
  realTimeVisualAndAudio ∧ memberInQuebecOrBorderingProvince

/-- Section 38. Minutes entered, signed and approved no later than second subsequent meeting. -/
def boardMinuteApprovalGate
    (recorded signedBySecretaryAndChair approved : Prop) (meetingsAfter : Nat) : Prop :=
  recorded ∧ signedBySecretaryAndChair ∧ approved ∧ 1 ≤ meetingsAfter ∧ meetingsAfter ≤ 2

/-- Section 39. Protection for board members' good-faith official acts in functions. -/
def goodFaithOfficialActProtection
    (member officialAct withinFunctions inGoodFaith : Prop) : Prop :=
  member ∧ officialAct ∧ withinFunctions ∧ inGoodFaith

/-- Section 40. By-law fixes member remuneration/indemnity and additional chair/vice-chair amounts. -/
def boardCompensationBylawGate
    (fixesMemberAndOfficerPay bylaw : Prop) : Prop :=
  fixesMemberAndOfficerPay ∧ bylaw

/-- Section 41. Board may prescribe absence or voting-failure reductions and computation by by-law. -/
def boardCompensationReductionGate
    (bylawProvides absentOrFailsVote calculationComplies : Prop) : Prop :=
  bylawProvides ∧ absentOrFailsVote ∧ calculationComplies

/-- Section 42. Member may commit appropriations only with authorization and within amount fixed. -/
def memberAppropriationCommitmentGate
    (authorizedByBylawOrResolution : Prop) (spending limit : Nat) : Prop :=
  authorizedByBylawOrResolution ∧ spending ≤ limit

/-- Section 43. Member entitlement for chargeable expenses with statement/vouchers and applicable maximum. -/
def memberExpenseReimbursementGate
    (inFunctions chargeable statementsAndVouchers : Prop) (expense : Nat) (authorizedMaximum : Option Nat) : Prop :=
  inFunctions ∧ chargeable ∧ statementsAndVouchers ∧ expense ≤ authorizedMaximum.getD expense

/-- Section 44. Board may prescribe tariff for qualifying expense classes in Québec. -/
def expenseTariffBylawGate
    (chargeableExpense actPerformedInQuebec notForTravelOutsideQuebec bylawPrescribesTariff : Prop) : Prop :=
  chargeableExpense ∧ actPerformedInQuebec ∧ notForTravelOutsideQuebec ∧ bylawPrescribesTariff

/-- Section 45. Board may fix maximum for authorized act covered by tariff or eligible budget class. -/
def boardMaySetExpenseMaximum
    (boardAuthorizes coveredTariffAct budgetAppropriationClass : Prop) : Prop :=
  boardAuthorizes ∧ (coveredTariffAct ∨ budgetAppropriationClass)

/-- Section 46. Board appoints non-director secretary on director general recommendation. -/
def secretaryAppointmentGate
    (directorGeneralRecommends boardAppoints appointeeNotDirector : Prop) : Prop :=
  directorGeneralRecommends ∧ boardAppoints ∧ appointeeNotDirector

/-- Section 47. Board appoints non-director treasurer on director general recommendation. -/
def treasurerAppointmentGate
    (directorGeneralRecommends boardAppoints appointeeNotDirector : Prop) : Prop :=
  directorGeneralRecommends ∧ boardAppoints ∧ appointeeNotDirector

/-- Section 48. Chair, vice-chair, and employee signature routes. Separate facsimile condition. -/
def bindingSignatureGate
    (signedByChairOrViceChair signedByEmployee withinBylawScope : Prop) : Prop :=
  signedByChairOrViceChair ∨ (signedByEmployee ∧ withinBylawScope)

/-- Section 49. Board may regulate own powers and internal management by internal by-laws. -/
def internalBylawSubjectGate
    (regulatesExerciseOfPowers internalManagement : Prop) : Prop :=
  regulatesExerciseOfPowers ∨ internalManagement

/-- Section 50. Draft must accompany meeting notice unless deferred to later meeting. -/
def draftBylawNoticeAttachment
    (willBeConsidered previouslyDeferred copyIncluded : Prop) : Prop :=
  (willBeConsidered ∧ ¬ previouslyDeferred) → copyIncluded

/-- Section 51. Both signatures required for authentic original by-law. -/
def authenticBylawOriginal
    (signedByChair signedBySecretary : Prop) : Prop :=
  signedByChair ∧ signedBySecretary

/-- Section 52. Originals are recorded and held by secretary with publication attestation. -/
def bylawCustodyAndPublicationRecord
    (originalKeptInBook secretaryHasCustody attestationAttached : Prop) : Prop :=
  originalKeptInBook ∧ secretaryHasCustody ∧ attestationAttached

/-- Section 53. Ordinary published by-law begins fifteenth day following publication or later specified day. -/
def ordinaryBylawCommencement
    (publishedUnder60_1 excludedBySecondParagraph : Prop) (publicationDay effectiveDay : Nat) (laterSpecified : Option Nat) : Prop :=
  publishedUnder60_1 ∧ ¬ excludedBySecondParagraph ∧ effectiveDay = max (publicationDay + 15) (laterSpecified.getD (publicationDay + 15))

/-- Section 54. Authority by-law is public law and need not be specially pleaded. -/
def bylawNeedNotBeSpeciallyPleaded
    (validTransitAuthorityBylaw : Prop) : Prop :=
  validTransitAuthorityBylaw

/-- Section 19. Pregnancy, birth or adoption absences are protected for at most
    18 consecutive weeks. -/
def protectedAbsence (dueToPregnancyBirthOrAdoption : Prop) (consecutiveWeeks : Nat) : Prop :=
  dueToPregnancyBirthOrAdoption ∧ consecutiveWeeks ≤ 18

/-- Section 37. A majority participating remotely triggers recording and public release. -/
def recordingAndReleaseRequired (remote total : Nat) : Prop :=
  remote ≤ total ∧ total < 2 * remote

/-- Section 48. An authorized facsimile must be countersigned by an authorized person. -/
def facsimileEquivalentSignature (authorityAllows authorizedCountersignature : Prop) : Prop :=
  authorityAllows ∧ authorizedCountersignature

end QuebecLaw.PublicTransitAuthorities.Provisions001To057
