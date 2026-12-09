namespace QuebecLaw.ProfessionalCode.OutOfQuebecTechnologistPermits

inductive Province where
  | britishColumbia | alberta | saskatchewan | manitoba | ontario
  | quebec | newBrunswick | novaScotia | princeEdwardIsland | newfoundlandAndLabrador
  deriving DecidableEq

def sharedListedProvinces : List Province :=
  [.alberta, .saskatchewan, .manitoba, .ontario, .newBrunswick, .novaScotia]

def medicalTechnologistProvinces : List Province :=
  sharedListedProvinces ++ [.newfoundlandAndLabrador]

def professionalTechnologistProvinces : List Province :=
  sharedListedProvinces ++ [.britishColumbia]

def medicalTechnologistPermitRoute (province : Province) (legallyAuthorizedInProvince : Prop) :
    Prop :=
  province ∈ medicalTechnologistProvinces ∧ legallyAuthorizedInProvince

/-- The combined route requires authorization for both practice fields. -/
def combinedCytopathologyPermitRoute (province : Province)
    (legallyAuthorizedMedicalTechnology legallyAuthorizedCytopathology : Prop) : Prop :=
  medicalTechnologistPermitRoute province legallyAuthorizedMedicalTechnology ∧
    legallyAuthorizedCytopathology

def professionalTechnologistPermitRoute (province : Province)
    (legallyAuthorizedInProvince : Prop) : Prop :=
  province ∈ professionalTechnologistProvinces ∧ legallyAuthorizedInProvince

def applicationComplete (writtenToSecretaryOnOrderForm authorizationProved feePaid : Prop) :
    Prop :=
  writtenToSecretaryOnOrderForm ∧ authorizationProved ∧ feePaid

/-- C-26, r. 240, s. 3 adds proof of authorization free from restrictions or limits. -/
def medicalTechnologistApplicationComplete (writtenToSecretaryOnOrderForm authorizationProved
    feePaid unrestrictedAuthorizationProved : Prop) : Prop :=
  applicationComplete writtenToSecretaryOnOrderForm authorizationProved feePaid ∧
    unrestrictedAuthorizationProved

end QuebecLaw.ProfessionalCode.OutOfQuebecTechnologistPermits
