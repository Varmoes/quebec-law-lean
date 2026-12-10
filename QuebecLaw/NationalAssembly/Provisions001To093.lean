namespace QuebecLaw.NationalAssembly.Provisions001To093

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Assembly membership based on election and official transmission. -/
def assemblyMembership (c : Context) (electedForStatutoryDivision transmittedUnderElectionAct380 : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (electedForStatutoryDivision ∧ transmittedUnderElectionAct380)

/-- Section 2. Parliament comprises Assembly and Lieutenant-Governor. -/
def parliamentComposition (c : Context) (assembly lieutenantGovernor : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (assembly ∧ lieutenantGovernor)

/-- Section 3. Legislative power exercised by Parliament. -/
def parliamentLegislativeAuthority (c : Context) (exercisesLegislativePower : Prop) : Prop :=
  c.sectionApplies "3" ∧
    (exercisesLegislativePower)

/-- Section 4. Assembly oversight of acts of government and its entities. -/
def assemblyGovernmentSupervision (c : Context) (actOfGovernmentOrDepartmentOrAgency : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (actOfGovernmentOrDepartmentOrAgency)

/-- Section 5. Lieutenant-Governor exercises specified Assembly powers. -/
def lieutenantGovernorAssemblyActions (c : Context) (byLieutenantGovernor concernsConvocationProrogationOrDissolution : Prop) : Prop :=
  c.sectionApplies "5" ∧
    (byLieutenantGovernor ∧ concernsConvocationProrogationOrDissolution)

/-- Section 6. Archived ordinary August endpoint and conditional February endpoint. -/
def ordinaryLegislatureEndDate (c : Context) (mostRecentPollingYear prescribedEndYear month day : Nat) (publishedUnder129_1 leapEndYear : Bool) : Prop :=
  c.sectionApplies "6" ∧
    (if publishedUnder129_1 then prescribedEndYear = mostRecentPollingYear + 5 ∧ month = 2 ∧ day = (if leapEndYear then 28 else 27) else prescribedEndYear = mostRecentPollingYear + 4 ∧ month = 8 ∧ day = 29)

/-- Section 7. Assembly may sit in Québec City or elsewhere in Québec. -/
def assemblySittingLocation (c : Context) (villeDeQuebec anotherPlaceInQuebec : Prop) : Prop :=
  c.sectionApplies "7" ∧
    (villeDeQuebec ∨ anotherPlaceInQuebec)

/-- Section 8. One-sixth quorum or one-tenth if committee sits, including President. -/
def assemblyQuorum (c : Context) (members present : Nat) (presidentPresent committeeSitting : Prop) : Prop :=
  c.sectionApplies "8" ∧
    (presidentPresent ∧ present ≤ members ∧ ((committeeSitting ∧ members ≤ 10 * present) ∨ (¬ committeeSitting ∧ members ≤ 6 * present)))

/-- Section 9. Assembly sets and enforces its own procedure. -/
def assemblyProcedureAuthority (c : Context) (assemblyEstablishedRules assemblyEnforcesRules : Prop) : Prop :=
  c.sectionApplies "9" ∧
    (assemblyEstablishedRules ∧ assemblyEnforcesRules)

/-- Section 10. Assembly committees composed of Members for assigned mandate. -/
def assemblyCommitteeMandate (c : Context) (appointedByAssembly membersOfAssembly assignedJurisdictionOrMandate : Prop) : Prop :=
  c.sectionApplies "10" ∧
    (appointedByAssembly ∧ membersOfAssembly ∧ assignedJurisdictionOrMandate)

/-- Section 11. Appointment and referral function of Committee on the Assembly. -/
def assemblyCommittee (c : Context) (committeeOnAssemblyAppointed examinesReferredMatter : Prop) : Prop :=
  c.sectionApplies "11" ∧
    (committeeOnAssemblyAppointed ∧ examinesReferredMatter)

/-- Section 12. Committee may form subcommittee of Assembly Members. -/
def assemblySubcommitteeComposition (c : Context) (formedByCommittee membersOfAssembly : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (formedByCommittee ∧ membersOfAssembly)

/-- Section 13. Committee or subcommittee may sit outside Assembly session. -/
def committeeSittingOutsideSession (c : Context) (committeeOrSubcommittee : Prop) : Prop :=
  c.sectionApplies "13" ∧
    (committeeOrSubcommittee)

/-- Section 14. Committee or subcommittee may sit anywhere in Québec subject to Standing Orders. -/
def committeeSittingPlace (c : Context) (withinQuebec standingOrdersRespected : Prop) : Prop :=
  c.sectionApplies "14" ∧
    (withinQuebec ∧ standingOrdersRespected)

/-- Section 15. Schedule I oath before sitting. -/
def memberOathBeforeSitting (c : Context) (memberSits scheduleIOathTaken : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (memberSits → scheduleIOathTaken)

/-- Section 16. Oral resignation at sitting or written resignation with two other members’ countersignatures. -/
def memberResignation (c : Context) (oralAtSitting writingSentToPresidentOrSecretaryGeneral : Prop) (otherMemberCountersignatures : Nat) : Prop :=
  c.sectionApplies "16" ∧
    (oralAtSitting ∨ (writingSentToPresidentOrSecretaryGeneral ∧ 2 ≤ otherMemberCountersignatures))

/-- Section 17. Selected statutory vacancy grounds. -/
def selectedSeatVacancyGrounds (c : Context) (death resignation federalOrOtherProvinceCandidacy senateAppointment : Prop) : Prop :=
  c.sectionApplies "17" ∧
    (death ∨ resignation ∨ federalOrOtherProvinceCandidacy ∨ senateAppointment)

/-- Section 18. Nullity of subsequent election where contestation produces different declared winner. -/
def subsequentContestedSeatElectionNullity (c : Context) (vacancyWhileElectionContestedOrContestable subsequentElectionSameLegislature courtDeclaredDifferentPerson : Prop) : Prop :=
  c.sectionApplies "18" ∧
    (vacancyWhileElectionContestedOrContestable ∧ subsequentElectionSameLegislature ∧ courtDeclaredDifferentPerson)

/-- Section 19. President then three Vice-Presidents at first sitting with specified affiliation. -/
def assemblyPresidingOfficerElections (c : Context) (firstSittingOfNewAssembly presidentFirst firstAndSecondVicePresidentsGovernment thirdVicePresidentOfficialOpposition : Prop) : Prop :=
  c.sectionApplies "19" ∧
    (firstSittingOfNewAssembly ∧ presidentFirst ∧ firstAndSecondVicePresidentsGovernment ∧ thirdVicePresidentOfficialOpposition)

/-- Section 20. Vice-President exercises parliamentary duties on absence, inability or request. -/
def vicePresidentParliamentarySubstitution (c : Context) (presidentAbsentUnableOrRequests vicePresidentActs : Prop) : Prop :=
  c.sectionApplies "20" ∧
    (presidentAbsentUnableOrRequests → vicePresidentActs)

/-- Section 21. Secretary General notice and Assembly designation of interim President. -/
def interimParliamentaryPresident (c : Context) (presidentAndAllVicePresidentsUnavailable secretaryGeneralNotified assemblyDesignatedMember : Prop) : Prop :=
  c.sectionApplies "21" ∧
    (presidentAndAllVicePresidentsUnavailable → secretaryGeneralNotified ∧ assemblyDesignatedMember)

/-- Section 22. Notice of vacancy and no business until replacement election. -/
def vacantPresidentStopsBusiness (c : Context) (officeVacant secretaryGeneralInformed transactsBusinessBeforeNewElection : Prop) : Prop :=
  c.sectionApplies "22" ∧
    (officeVacant → secretaryGeneralInformed ∧ ¬ transactsBusinessBeforeNewElection)

/-- Section 23. President carries out duties conferred by Assembly. -/
def presidentAssignedDuties (c : Context) (assemblyConferred dutyCarriedOut : Prop) : Prop :=
  c.sectionApplies "23" ∧
    (assemblyConferred → dutyCarriedOut)

/-- Section 24. Presiding officers hold over following dissolution. -/
def presidingOfficerDissolutionHoldover (c : Context) (presidentOrVicePresident assemblyDissolved replacedOrReappointedByNewAssembly : Prop) : Prop :=
  c.sectionApplies "24" ∧
    (presidentOrVicePresident ∧ assemblyDissolved ∧ ¬ replacedOrReappointedByNewAssembly)

/-- Section 25. Ordinary ceiling of 20 with temporary ceiling of 25 during 43rd Legislature. -/
def parliamentaryAssistantCeiling (c : Context) (assistants : Nat) (during43rdLegislature : Bool) : Prop :=
  c.sectionApplies "25" ∧
    (assistants ≤ (if during43rdLegislature then 25 else 20))

/-- Section 26. Assembly appoints Secretary General and at least one associate on Prime Minister motion. -/
def secretaryGeneralAppointments (c : Context) (primeMinisterMoved assemblyAppointedSecretaryGeneral : Prop) (associates : Nat) : Prop :=
  c.sectionApplies "26" ∧
    (primeMinisterMoved ∧ assemblyAppointedSecretaryGeneral ∧ 1 ≤ associates)

/-- Section 27. Associate designated by President during absence, inability or vacancy. -/
def associateSecretaryGeneralReplacement (c : Context) (secretaryGeneralAbsentUnableOrVacant presidentDesignatedAssociate : Prop) : Prop :=
  c.sectionApplies "27" ∧
    (secretaryGeneralAbsentUnableOrVacant → presidentDesignatedAssociate)

/-- Section 28. Secretary General carries out Assembly-assigned duties. -/
def secretaryGeneralAssignedDuties (c : Context) (assemblyConferred dutiesCarriedOut : Prop) : Prop :=
  c.sectionApplies "28" ∧
    (assemblyConferred → dutiesCarriedOut)

/-- Section 29. Assembly passage and Lieutenant-Governor assent. -/
def legislativePassageAndAssent (c : Context) (assemblyPassed lieutenantGovernorAssented : Prop) : Prop :=
  c.sectionApplies "29" ∧
    (assemblyPassed ∧ lieutenantGovernorAssented)

/-- Section 30. Members may present bills, with specified public-finance or property bills reserved to ministers. -/
def billPresentation (c : Context) (member minister fiscalOrProvincialPropertyBill : Prop) : Prop :=
  c.sectionApplies "30" ∧
    (member ∧ (fiscalOrProvincialPropertyBill → minister))

/-- Section 31. Bilingual enacting formulas, excluding surrounding typography. -/
def enactingFormula (c : Context) (french : Bool) (opening : String) : Prop :=
  c.sectionApplies "31" ∧
    opening = (if french then "Le Parlement du Québec décrète ce qui suit:"
      else "The Parliament of Québec enacts as follows:")

/-- Section 32. Secretary General records assent date as part of Act. -/
def recordAssentDate (c : Context) (actAssented secretaryGeneralEnteredAssentDate : Prop) : Prop :=
  c.sectionApplies "32" ∧
    (actAssented → secretaryGeneralEnteredAssentDate)

/-- Section 33. Certified true copy may replace lost or destroyed original. -/
def substituteCertifiedActOriginal (c : Context) (originalLostOrDestroyed trueCopyCertified secretaryGeneralSubstituted : Prop) : Prop :=
  c.sectionApplies "33" ∧
    (originalLostOrDestroyed ∧ trueCopyCertified ∧ secretaryGeneralSubstituted)

/-- Section 34. Secretary General seals each certified true copy. -/
def sealCertifiedActCopy (c : Context) (secretaryGeneralCertified secretaryGeneralSealAffixed : Prop) : Prop :=
  c.sectionApplies "34" ∧
    (secretaryGeneralCertified → secretaryGeneralSealAffixed)

/-- Section 35. Certified copy sent after assent to Official Publisher. -/
def sendAssentedActCopyToPublisher (c : Context) (actAssented certifiedTrueCopySentToOfficialPublisher : Prop) : Prop :=
  c.sectionApplies "35" ∧
    (actAssented → certifiedTrueCopySentToOfficialPublisher)

/-- Section 36. Annual publication of statutes assented to in preceding year. -/
def annualActsCompilation (c : Context) (annuallyPublished containsPrecedingYearAssentedStatutes : Prop) : Prop :=
  c.sectionApplies "36" ∧
    (annuallyPublished ∧ containsPrecedingYearAssentedStatutes)

/-- Section 37. Office by-law governs legislative and parliamentary publications. -/
def assemblyPublicationBylaw (c : Context) (officeBylaw setsPrintingPublicationAndDistributionTerms : Prop) : Prop :=
  c.sectionApplies "37" ∧
    (officeBylaw ∧ setsPrintingPublicationAndDistributionTerms)

/-- Section 38. Annual compilation delivered to both specified recipients. -/
def deliverAnnualStatuteCompilation (c : Context) (deliveredToLieutenantGovernor deliveredToQuebecRegistrar : Prop) : Prop :=
  c.sectionApplies "38" ∧
    (deliveredToLieutenantGovernor ∧ deliveredToQuebecRegistrar)

/-- Section 39. Delivery of requested certified copy upon payment. -/
def requestedCertifiedTrueCopies (c : Context) (copyRequested regulatedCostPaid suppliedBySecretaryOrEffectiveDesignee : Prop) : Prop :=
  c.sectionApplies "39" ∧
    (copyRequested ∧ regulatedCostPaid → suppliedBySecretaryOrEffectiveDesignee)

/-- Section 40. Certified copy or Official Publisher text proves existence and contents. -/
def authenticActEvidence (c : Context) (certifiedBySecretaryOrDesignee officialPublisherText : Prop) : Prop :=
  c.sectionApplies "40" ∧
    (certifiedBySecretaryOrDesignee ∨ officialPublisherText)

/-- Section 41. Requester owes prescribed fees for private bill. -/
def privateBillFees (c : Context) (requestedPrivateBill prescribedFeesPaid : Prop) : Prop :=
  c.sectionApplies "41" ∧
    (requestedPrivateBill → prescribedFeesPaid)

/-- Section 42. Assembly may protect proceedings from interference. -/
def assemblyProtectsProceedings (c : Context) (interferenceWithAssemblyProceeding : Prop) : Prop :=
  c.sectionApplies "42" ∧
    (interferenceWithAssemblyProceeding)

/-- Section 43. Full independence in carrying out member duties. -/
def memberIndependence (c : Context) (memberCarryingOutDuties : Prop) : Prop :=
  c.sectionApplies "43" ∧
    (memberCarryingOutDuties)

/-- Section 44. Prosecution, arrest and imprisonment immunity for covered parliamentary acts. -/
def parliamentaryActImmunity (c : Context) (member parliamentaryDutiesInAssemblyOrCommittee protectedSpeechActOrTabling : Prop) : Prop :=
  c.sectionApplies "44" ∧
    (member ∧ parliamentaryDutiesInAssemblyOrCommittee ∧ protectedSpeechActOrTabling)

/-- Section 45. Protection against appearance, arrest or detention for contempt during qualifying sitting and two days each side. -/
def contemptProtectionWindow (c : Context) (member qualifyingSittingOrParticipation : Prop) (daysFromSitting : Int) : Prop :=
  c.sectionApplies "45" ∧
    (member ∧ qualifyingSittingOrParticipation ∧ -2 ≤ daysFromSitting ∧ daysFromSitting ≤ 2)

/-- Section 46. Witness appearance exemption during qualifying sitting and two days each side. -/
def memberWitnessExemption (c : Context) (member qualifyingSittingOrParticipation : Prop) (daysFromSitting : Int) : Prop :=
  c.sectionApplies "46" ∧
    (member ∧ qualifyingSittingOrParticipation ∧ -2 ≤ daysFromSitting ∧ daysFromSitting ≤ 2)

/-- Section 47. Discretionary witness exemption for required staff member. -/
def assemblyStaffWitnessExemption (c : Context) (staffMember presidentConsidersAttendanceNeededForAssemblyWork : Prop) : Prop :=
  c.sectionApplies "47" ∧
    (staffMember ∧ presidentConsidersAttendanceNeededForAssemblyWork)

/-- Section 48. Protection for covered unedited debates, reports, official summaries and documents. -/
def uneditedParliamentaryPublicationImmunity (c : Context) (coveredUneditedPublicationOrDistribution : Prop) : Prop :=
  c.sectionApplies "48" ∧
    (coveredUneditedPublicationOrDistribution)

/-- Section 49. Malicious intent necessary for adverse finding on covered abstract or account. -/
def parliamentaryAbstractLiabilityGate (c : Context) (coveredAbstractOrAccount maliciousIntentProven : Prop) : Prop :=
  c.sectionApplies "49" ∧
    (coveredAbstractOrAccount ∧ maliciousIntentProven)

/-- Section 50. Admissibility of certified written or audiovisual copy. -/
def certifiedParliamentaryMaterialEvidence (c : Context) (documentUnder48Or49 writtenOrAudiovisual certifiedBySecretaryGeneral : Prop) : Prop :=
  c.sectionApplies "50" ∧
    (documentUnder48Or49 ∧ writtenOrAudiovisual ∧ certifiedBySecretaryGeneral)

/-- Section 51. Assembly or committee may compel appearance, answers and production. -/
def assemblyCompelsAppearance (c : Context) (assemblyOrCommittee personOrMaterialNeededForProceeding : Prop) : Prop :=
  c.sectionApplies "51" ∧
    (assemblyOrCommittee ∧ personOrMaterialNeededForProceeding)

/-- Section 52. Schedule II oath when required by specified official or member. -/
def parliamentaryWitnessOath (c : Context) (appearingPerson requiredByAuthorizedMemberOrChair scheduleIIOath : Prop) : Prop :=
  c.sectionApplies "52" ∧
    (appearingPerson ∧ requiredByAuthorizedMemberOrChair ∧ scheduleIIOath)

/-- Section 53. Protected against testimony used against witness except for perjury prosecution. -/
def parliamentaryTestimonyUseProtection (c : Context) (testifiedBeforeCoveredBody perjuryProsecution : Prop) : Prop :=
  c.sectionApplies "53" ∧
    (testifiedBeforeCoveredBody ∧ ¬ perjuryProsecution)

/-- Section 54. No action for good-faith official acts in statutory duty or covered parliamentary order. -/
def officialGoodFaithActionProtection (c : Context) (officialAct performedInAssignedDutyOrCoveredOrder goodFaith : Prop) : Prop :=
  c.sectionApplies "54" ∧
    (officialAct ∧ performedInAssignedDutyOrCoveredOrder ∧ goodFaith)

/-- Section 55. Selected parliamentary privilege breaches concerning orders, testimony and false documents. -/
def selectedParliamentaryPrivilegeBreaches (c : Context) (refusesCoveredOrder falseOrIncompleteTestimony submitsFalseDocumentIntendingDeceit : Prop) : Prop :=
  c.sectionApplies "55" ∧
    (refusesCoveredOrder ∨ falseOrIncompleteTestimony ∨ submitsFalseDocumentIntendingDeceit)

/-- Section 56. Refusal of assistance to authorized warrant implementer is a privilege breach. -/
def warrantAssistanceRefusal (c : Context) (authorizedWarrantImplementer demandedAssistance refused : Prop) : Prop :=
  c.sectionApplies "56" ∧
    (authorizedWarrantImplementer ∧ demandedAssistance ∧ refused)

/-- Section 56.1. Member may seek Superior Court injunction against covered abusive interference or unlawful privacy infringement. -/
def memberInjunctionApplication (c : Context) (member affectedDueToElectedOffice actorNotMember abusiveHindrance protectedDemocraticOpinion unlawfulPrivacyInterference : Prop) : Prop :=
  c.sectionApplies "56.1" ∧
    (member ∧ affectedDueToElectedOffice ∧ actorNotMember ∧ ((abusiveHindrance ∧ ¬ protectedDemocraticOpinion) ∨ unlawfulPrivacyInterference))

/-- Section 85. Complaint by one Member against another without serious reason breaches privileges. -/
def baselessMemberComplaintBreach (c : Context) (memberComplainedInAssembly againstAnotherMember seriousReason : Prop) : Prop :=
  c.sectionApplies "85" ∧
    (memberComplainedInAssembly ∧ againstAnotherMember ∧ ¬ seriousReason)

/-- Section 85.1. Defense and judicial cost entitlement for qualifying third-party proceedings. -/
def memberProceedingsCostEntitlement (c : Context) (memberOrFormerMember thirdPartyProceedings officialDutyActOrOmission restrictionsSatisfied : Prop) : Prop :=
  c.sectionApplies "85.1" ∧
    (memberOrFormerMember ∧ thirdPartyProceedings ∧ officialDutyActOrOmission ∧ restrictionsSatisfied)

/-- Section 85.2. Required disposition for Member criminal defense and judicial cost payment. -/
def memberCriminalCostDisposition (c : Context) (withdrawnOrDismissed finalAcquittal discharged : Prop) : Prop :=
  c.sectionApplies "85.2" ∧
    (withdrawnOrDismissed ∨ finalAcquittal ∨ discharged)

/-- Section 85.3. No payment and recovery after final penal conviction absent recognized reasonable reliance. -/
def recoverPenalDefenceCosts (c : Context) (finalGuiltyJudgment officeFoundReasonableRelianceAfterJurisconsultAdvice : Prop) : Prop :=
  c.sectionApplies "85.3" ∧
    (finalGuiltyJudgment ∧ ¬ officeFoundReasonableRelianceAfterJurisconsultAdvice)

/-- Section 85.4. No payment and recovery following final civil liability and requisite bad-faith finding. -/
def recoverCivilDefenceCosts (c : Context) (finalDutyRelatedCivilLiability officeFoundBadFaithAfterJurisconsultAdvice : Prop) : Prop :=
  c.sectionApplies "85.4" ∧
    (finalDutyRelatedCivilLiability ∧ officeFoundBadFaithAfterJurisconsultAdvice)

/-- Section 86. Statutory establishment of Office of National Assembly. -/
def officeOfAssemblyEstablished (c : Context) (officeEstablishedUnderStatute : Prop) : Prop :=
  c.sectionApplies "86" ∧
    (officeEstablishedUnderStatute)

/-- Section 87. President chairs Office with nine other Members. -/
def officeOfAssemblyComposition (c : Context) (otherMembers : Nat) (presidentChairs : Prop) : Prop :=
  c.sectionApplies "87" ∧
    (otherMembers = 9 ∧ presidentChairs)

/-- Section 88. Five Government appointees and four opposition seats split if several opposition parties. -/
def officeMemberPartyAllocation (c : Context) (government officialOpposition otherOpposition : Nat) (severalOppositionParties qualifyingOtherPartyChosen : Prop) : Prop :=
  c.sectionApplies "88" ∧
    (government = 5 ∧ ((¬ severalOppositionParties ∧ officialOpposition = 4 ∧ otherOpposition = 0) ∨ (severalOppositionParties ∧ officialOpposition = 3 ∧ otherOpposition = 1 ∧ qualifyingOtherPartyChosen)))

end QuebecLaw.NationalAssembly.Provisions001To093
