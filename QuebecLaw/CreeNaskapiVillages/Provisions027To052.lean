namespace QuebecLaw.CreeNaskapiVillages.Provisions027To052

def provisionsIntegrated24 (appliesToMunicipalityInAdaptedForm : Prop) : Prop :=
  appliesToMunicipalityInAdaptedForm

/-- Old Cities and Towns Act section ranges and standalone references are kept as printed labels. -/
def excludedReferences25 : List String :=
  ["1–4a", "12–17", "20–25", "27", "30–50", "55–60", "61a", "63", "64a", "69a", "69b",
   "78", "80(2)", "85a", "106", "107", "122–345", "398a–398o", "412", "421", "426(17)",
   "429b–432", "441", "475", "478a", "479a", "484–515", "520", "521a", "523", "524",
   "530", "531", "533", "576–579", "582–585", "587–604", "610c", "642–697"]

def taxReferences26 : List String := ["518", "521", "522", "522a", "548–575"]

def propertyTaxProvisionsApply26 (ministerPublishedGazetteNoticeOfReceivedCouncilNotification :
    Prop) : Prop := ministerPublishedGazetteNoticeOfReceivedCouncilNotification

def replacementReferences27 : List String := ["5", "19", "28", "29", "54a", "61", "62", "64"]

def signatureByMark27_5 (unableToSign requiredToSign markInPresenceOfWitness witnessSigns :
    Prop) : Prop :=
  unableToSign ∧ requiredToSign ∧ markInPresenceOfWitness ∧ witnessSigns

def firstSittingMayBeFixed27_19 (ministerDeterminedOaths : Prop) (sworn members : Nat) : Prop :=
  ministerDeterminedOaths ∧ sworn ≤ members ∧ members < 2 * sworn

def surroundingLandJurisdiction27_28 (insideMunicipalTerritory specialOutsideAuthority
    surroundedLand qualifyingLegacyTitle : Prop) : Prop :=
  insideMunicipalTerritory ∨ specialOutsideAuthority ∨ (surroundedLand ∧ qualifyingLegacyTitle)

def watersPoliceJurisdiction27_29 (watersBoundTerritory inFrontOfTerritory
    withinMidline notWithinOtherMunicipality : Prop) (widthMetres offshoreDistanceMetres : Nat) :
    Prop :=
  watersBoundTerritory ∧ inFrontOfTerritory ∧ withinMidline ∧ notWithinOtherMunicipality ∧
    (3000 < widthMetres → offshoreDistanceMetres ≤ 1500)

def actingMayorAuthority27_54a (mayorAwayFromRelevantCategoryLands mayorRefuses mayorUnable : Prop) :
    Prop :=
  mayorAwayFromRelevantCategoryLands ∨ mayorRefuses ∨ mayorUnable

def provisionalAppointment27_61 (communityRequested : Prop) (refusing members : Nat) : Prop :=
  communityRequested ∧ refusing ≤ members ∧ members < 2 * refusing

def councilOfficeGate27_62 (oathInPrescribedFormTaken : Prop) : Prop :=
  oathInPrescribedFormTaken

def preMeetingOathCertificate27_62 (takenBeforeFirstMeeting mailedByMemberRegistered : Prop)
    (elapsedDays : Nat) : Prop :=
  takenBeforeFirstMeeting → mailedByMemberRegistered ∧ elapsedDays ≤ 5

def refusalToAct27_62 (notSwornWithin30DaysOfLatestRelevantDate : Prop) : Prop :=
  notSwornWithin30DaysOfLatestRelevantDate

def municipalRemunerationBylaw27_64 (bylawSubmittedToGovernmentForApproval : Prop) : Prop :=
  bylawSubmittedToGovernmentForApproval

def territorialPoliceReplacementExcluded27_1 (creeVillage policePurpose regionalForceEstablished :
    Prop) : Prop :=
  creeVillage ∧ policePurpose ∧ regionalForceEstablished

def planningCommission28 (councilSetsNumber selectedFromAuthorizedMemberClasses : Prop) : Prop :=
  councilSetsNumber ∧ selectedFromAuthorizedMemberClasses

def staffingReplacementReferences29 : List Nat := [69, 70, 76, 95, 104, 105]

def staffAppointment29_69 (appointedByCouncilResolution salarySet : Prop) : Prop :=
  appointedByCouncilResolution ∧ salarySet

def staffOath29_70 (tookPrescribedOathBeforeEnteringOffice : Prop) : Prop :=
  tookPrescribedOathBeforeEnteringOffice

def handoverDuty29_76 (staffMemberAbsentFromRelevantLandOrDeceased
    representativesOrHeirsDeliverRecordsAndPropertyToMayorOrCouncilOffice : Prop)
    (elapsedMonths : Nat) : Prop :=
  staffMemberAbsentFromRelevantLandOrDeceased →
    representativesOrHeirsDeliverRecordsAndPropertyToMayorOrCouncilOffice ∧ elapsedMonths ≤ 1

def municipalDeposit29_95 (legalInstitutionDesignatedByCouncil otherMethodOrPlaceApprovedByMinister
    conformsToOtherLegalProvisions : Prop) : Prop :=
  conformsToOtherLegalProvisions ∧
    (legalInstitutionDesignatedByCouncil ∨ otherMethodOrPlaceApprovedByMinister)

def ordinaryAudit29_104 (exemptionGranted onCouncilRequest timelyAppointment
    accountsExamined reportToCouncil certifiedCopySentPromptly : Prop) (daysAfterYearEnd : Nat) :
    Prop :=
  (exemptionGranted ∧ onCouncilRequest) ∨
    (timelyAppointment ∧ accountsExamined ∧ reportToCouncil ∧ daysAfterYearEnd ≤ 60 ∧
      certifiedCopySentPromptly)

def specialAuditMayBeOrdered29_105 (ministerHasReasonToBelieveJustified : Prop)
    (yearOffset : Nat) : Prop :=
  ministerHasReasonToBelieveJustified ∧ 1 ≤ yearOffset ∧ yearOffset ≤ 5

def quarterlyReport30 (preparedWithChiefOfficers priorThreeMonthsWorkComplete
    includesUsefulForwardSuggestions : Prop) : Prop :=
  preparedWithChiefOfficers ∧ priorThreeMonthsWorkComplete ∧ includesUsefulForwardSuggestions

def councilProcedureReplacementReferences31 : List Nat :=
  [346, 351, 354, 362, 366, 367, 368, 372, 375, 376, 380, 381]

def ordinarySittings31_346 (datesAndHoursSetByBylaw : Prop) (monthsBetweenSittings : Nat) :
    Prop :=
  datesAndHoursSetByBylaw ∧ monthsBetweenSittings ≤ 3

def requisitionSpecialSitting31_351 (mayorRefused requisitionSigned specifiesBusiness
    allOtherMembersRequest : Prop) (councilMembers signatoryMembers : Nat) : Prop :=
  mayorRefused ∧ requisitionSigned ∧ specifiesBusiness ∧
    ((3 < councilMembers ∧ 3 ≤ signatoryMembers) ∨
     (councilMembers ≤ 3 ∧ allOtherMembersRequest))

def adjournForNoQuorum31_354 (noQuorumEstablished : Prop)
    (elapsedMinutes councilMembers participatingMembers : Nat) : Prop :=
  noQuorumEstablished ∧ 30 ≤ elapsedMinutes ∧
    ((3 < councilMembers ∧ 2 ≤ participatingMembers) ∨
      (councilMembers ≤ 3 ∧ 1 ≤ participatingMembers))

end QuebecLaw.CreeNaskapiVillages.Provisions027To052
