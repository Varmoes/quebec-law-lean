namespace QuebecLaw.HighwaySafety.TrafficSignsAndWorkZones

/-- Section 296 delegates limited-access restrictions by posted class. -/
def limitedAccessRestrictionAuthorized (maintainer limitedAccess properSigns classifiedVehicles :
    Bool) : Bool :=
  maintainer && limitedAccess && properSigns && classifiedVehicles

def autorouteDesignationAuthorized (transportMinister publicHighway properSigns : Bool) : Bool :=
  transportMinister && publicHighway && properSigns

def tollSignRequired (maintainedPublicHighway dutyRequiredForUse : Bool) : Bool :=
  maintainedPublicHighway && dutyRequiredForUse

def tollSignComplies (properSign indicatesRates hasMinisterRequiredInformation : Bool) : Bool :=
  properSign && indicatesRates && hasMinisterRequiredInformation

def builtUpAreaPostedLimit (municipalityCovered maintainsHighway leadsToBuiltUpArea : Bool) :
    Option Nat :=
  if municipalityCovered && maintainsHighway && leadsToBuiltUpArea then some 50 else none

/-- Section 299 leaves the ordinary Code limit in effect if the by-law rate is unposted. -/
def municipalSpeedLimit (section328Limit bylawLimit : Nat) (validBylaw properlyPosted : Bool) :
    Nat :=
  if validBylaw && properlyPosted then bylawLimit else section328Limit

def speedExceedsLimit (limit travellingSpeed : Nat) : Bool := travellingSpeed > limit

def ministerDecisionPrevails (caseUnder329 : Bool) : Bool := caseUnder329

def municipalityMustRemoveSigns (caseUnder329 noticeFromMinister : Bool) : Bool :=
  caseUnder329 && noticeFromMinister

def ministerMayRemoveAtMunicipalExpense (caseUnder329 noticeFromMinister timeExpired
    notRemoved : Bool) : Bool :=
  caseUnder329 && noticeFromMinister && timeExpired && notRemoved

def electronicLoggingRequired (responsibleMaintainer publicHighway
    speedDisplayedOnIlluminatedMessageSign : Bool) : Bool :=
  responsibleMaintainer && publicHighway && speedDisplayedOnIlluminatedMessageSign

def electronicLoggingComplies (recorded loggedElectronically meetsRegulatoryConditions
    includesRequiredInformation : Bool) : Bool :=
  recorded && loggedElectronically && meetsRegulatoryConditions && includesRequiredInformation

/-- Section 301 general rule. Section 303 supplies a separate work or road-check exception. -/
def generalSignInstallationAllowed (responsibleMaintainer : Bool) : Bool :=
  responsibleMaintainer

def generalVehicleSignUseAllowed (responsibleMaintainer policeCar : Bool) : Bool :=
  responsibleMaintainer || policeCar

def unauthorizedSignMayBeRemoved (responsibleMaintainer contravenesSection301 : Bool) : Bool :=
  responsibleMaintainer && contravenesSection301

def occupationOrRoadCheckSignsRequired (occupiesHighway authorizedWork roadCheck : Bool) : Bool :=
  (occupiesHighway && authorizedWork) || roadCheck

def temporarySignsComply (meetsMinisterStandards presentForDuration : Bool) : Bool :=
  meetsMinisterStandards && presentForDuration

def workZoneChangeAuthorized (responsibleMaintainer constructionOrMaintenance
    temporarySignsMeetStandards : Bool) : Bool :=
  responsibleMaintainer && constructionOrMaintenance && temporarySignsMeetStandards

def workZoneRegisterComplies (recordsDecision recordsLocation recordsDuration : Bool) : Bool :=
  recordsDecision && recordsLocation && recordsDuration

def installationProvesDecision (signsInstalledUnderSection303_1 : Bool) : Bool :=
  signsInstalledUnderSection303_1

def workZoneSpeedProhibited (postedUnderSection303_1 : Bool) (postedLimit travellingSpeed : Nat) :
    Bool :=
  postedUnderSection303_1 && speedExceedsLimit postedLimit travellingSpeed

end QuebecLaw.HighwaySafety.TrafficSignsAndWorkZones
