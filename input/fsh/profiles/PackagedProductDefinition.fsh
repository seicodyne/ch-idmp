Profile: CHIDMPPackagedProductDefinition
Parent: PackagedProductDefinition
Id: ch-idmp-packagedproductdefinition
Title: "PackagedProductDefinition"
Description: "Profile of the PackagedProductDefinition resource for representing a medically related item or items, in a container or package."
* . ^short = "PackagedProductDefinition"

// Packaged Medicinal Product

* packageFor only Reference(CHIDMPMedicinalProductDefinition)

// Marketing status

// Country
* marketingStatus.country = $country#CH

// Marketing Status - Swissmedic and Refdata codings
* marketingStatus.status.coding 1..*
* marketingStatus.status.coding ^slicing.discriminator[0].type = #value
* marketingStatus.status.coding ^slicing.discriminator[0].path = "system"
* marketingStatus.status.coding ^slicing.rules = #open
* marketingStatus.status.coding contains
    SMC 0..1 and
    Refdata 0..1

// Swissmedic Marketing Status
* marketingStatus.status.coding[SMC] from ChSMCMarketingStatusVS (required)
* marketingStatus.status.coding[SMC].system 1..1
* marketingStatus.status.coding[SMC].system = $SMC-MarketingStatusCS (exactly)
* marketingStatus.status.coding[SMC].code 1..1

// Refdata Marketing Status
* marketingStatus.status.coding[Refdata] from ChRefdataMarketingStatusVS (required)
* marketingStatus.status.coding[Refdata].system 1..1
* marketingStatus.status.coding[Refdata].system = $Refdata-MarketingStatusCS (exactly)
* marketingStatus.status.coding[Refdata].code 1..1

// Packaging Type
* packaging.type from EdqmPackagingVS (required)
* packaging.packaging.type from EdqmPackagingVS (required)
* packaging.packaging.packaging.type from EdqmPackagingVS (required)

* packaging.property.type
* packaging.property.value[x] 1..

// Shelf Life / Storage
* packaging.shelfLifeStorage.specialPrecautionsForStorage.coding from ChSMCSpecialPrecautionsForStorageVS (required)

// Package item reference(s)
* packaging.containedItem.item only CodeableReference(CHIDMPManufacturedItemDefinition or CHIDMPPackagedProductDefinition)