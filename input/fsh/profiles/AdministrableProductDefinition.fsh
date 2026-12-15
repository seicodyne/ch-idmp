Profile: CHIDMPAdministrableProductDefinition
Parent: AdministrableProductDefinition
Id: ch-idmp-administrableproductdefinition
Title: "CH IDMP AdministrableProductDefinition"
Description: "Profile of the AdministrableProductDefinition resource for representing a medicinal product in the final form which is suitable for administering to a patient."
* . ^short = "CH IDMP AdministrableProductDefinition"

//* contained ^short = "The ingredients of this administrable medicinal product as inline resources." tbc chris 15.10.

// Pharmaceutical Product Identifier (PhPID)
* identifier ^slicing.discriminator[+].type = #value
* identifier ^slicing.discriminator[=].path = "system"
* identifier ^slicing.rules = #open
* identifier contains PhPID 0..*

// PhPID
* identifier[PhPID].system 1..1
* identifier[PhPID].system = $PhPID (exactly)
* identifier[PhPID].value 1..1

* formOf only Reference(CHIDMPMedicinalProductDefinition)

// administrable dose form
* administrableDoseForm from EdqmPharmaceuticalDoseFormVS (required)

// unit of presentation
* unitOfPresentation from EdqmUnitOfPresentationVS (required)

// routeOfAdministration
* routeOfAdministration.code from EdqmRouteOfAdministrationVS (required)

// device reference
// * device only Reference(IDMPDeviceDefinition)

* producedFrom only Reference(CHIDMPManufacturedItemDefinition)