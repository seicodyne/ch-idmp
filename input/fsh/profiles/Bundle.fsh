Profile: CHIDMPBundle
Parent: Bundle
Id: ch-idmp-bundle
Title: "CH IDMP Bundle"
Description: "Profile of the Bundle resource for representing the set of resources collected into a single package." 
* . ^short = "CH IDMP Bundle"
* type = #collection (exactly)

// Require at least one entry, and each entry must contain a resource
* entry 1..* MS

// Define slicing on Bundle.entry
* entry ^slicing.discriminator[0].type = #type
* entry ^slicing.discriminator[0].path = "resource"
* entry ^slicing.rules = #open
* entry ^slicing.description = "Slicing by resource type"

// Define slices
* entry contains
    MedicinalProductDefinitionEntry 1..1 MS and
    PackagedProductDefinitionEntry 1..* MS and
    ManufacturedItemDefinitionEntry 0..* MS and
    AdministrableProductDefinition 0..* MS and
    Ingredient 1..* MS and
    OtherCHResourcesEntry 0..* MS and
    Organization 0..* MS

// Slice 1: MedicinalProductDefinition (exactly one)
* entry[MedicinalProductDefinitionEntry].resource only CHIDMPMedicinalProductDefinition

// Slice 2: PackagedProductDefinition (at least one)
* entry[PackagedProductDefinitionEntry].resource only CHIDMPPackagedProductDefinition

// Slice 3: ManufacturedItemDefinition (optional, multiple)
* entry[ManufacturedItemDefinitionEntry].resource only CHIDMPManufacturedItemDefinition

// Slice 4: AdministrableProductDefinition (optional, multiple)
* entry[AdministrableProductDefinition].resource only CHIDMPAdministrableProductDefinition

// Slice 5: Ingredient (at least one)
* entry[Ingredient].resource only CHIDMPIngredient

// Slice 6: Other CH-IDMP resources (optional, multiple)
* entry[OtherCHResourcesEntry].resource only CHIDMPRegulatedAuthorization or
                                             CHIDMPClinicalUseDefinitionIndication or
                                             CHIDMPDocumentReference

// Slice 7: Organization (optional, multiple)
* entry[Organization].resource only CHIDMPOrganization

RuleSet: bundleEntry(type, id)
* fullUrl = "http://fhir.ch-idmp.smc.admin.ch/{type}/{id}"
* resource = {id}
