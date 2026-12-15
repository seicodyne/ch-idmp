Profile: CHIDMPPackagedProductDefinition
Parent: PackagedProductDefinition
Id: ch-idmp-packagedproductdefinition
Title: "CH IDMP PackagedProductDefinition"
Description: "Profile of the PackagedProductDefinition resource for representing a medically related item or items, in a container or package."
* . ^short = "CH IDMP PackagedProductDefinition"

// Packaged Medicinal Product

* packageFor only Reference(CHIDMPMedicinalProductDefinition)

// Marketing Status 
* marketingStatus 0..1

// Marketing Status Country
* marketingStatus.country = $country#CH

// Marketing Status - only Refdata codes are permitted
* marketingStatus.status.coding 1..1
* marketingStatus.status.coding from ChRefdataMarketingStatusVS (required)
* marketingStatus.status.coding.system 1..1
* marketingStatus.status.coding.system = $Refdata-MarketingStatusCS (exactly)
* marketingStatus.status.coding.code 1..1

// Packaging Type
* packaging.type from EdqmPackagingVS (required)
* packaging.packaging.type from EdqmPackagingVS (required)
* packaging.packaging.packaging.type from EdqmPackagingVS (required)

* packaging.property.value[x] 1..

// Shelf Life / Storage
* packaging.shelfLifeStorage.specialPrecautionsForStorage.coding from ChSMCSpecialPrecautionsForStorageVS (required)

// Package item reference(s)
* packaging.containedItem.item only CodeableReference(CHIDMPManufacturedItemDefinition or CHIDMPPackagedProductDefinition)