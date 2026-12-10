import QuebecLaw.MunicipalContracts.Commencement2026

open QuebecLaw.MunicipalContracts.Commencement2026

example : verifiedCommencement 100 = some 20260401 := rfl
example : verifiedCommencement 101 = none := rfl
example : verifiedCommencement 114 = none := rfl
example : verifiedCommencement 115 = some 20260401 := rfl
example : verifiedCommencement 137 = none := rfl
example : verifiedCommencement 142 = some 20250325 := rfl
example : verifiedCommencement 267 = none := rfl
example : section266Commencement .generalApplication = some 20260401 := rfl
example : section266Commencement .section112FirstParagraph = none := rfl
example : section266Commencement .section137 = none := rfl
