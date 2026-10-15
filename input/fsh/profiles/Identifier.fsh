Profile: SMCLOCIdentifier
Parent: Identifier
Id: ch-smc-loc-identifier
Title: "SMC Identifier"
Description: "Identifier holding a number for Organisations registered at Swissmedic"
* system 1..
* system = "https://www.swissmedic.ch/fhir/identifier/locations" (exactly)
* system ^short = "SMCLocID"
* value 1..
* value ^short = "SMCLocID"

Profile: EMALOCIdentifier
Parent: Identifier
Id: ch-ema-loc-identifier
Title: "EMA LOC Identifier"
Description: "Identifier holding a number for LocID (Location Identifier of the European Medicines Agency - Organisation Management System OMS)"
* system 1..
* system = "http://spor.ema.europa.eu/v1/locations" (exactly)
* system ^short = "EMALocID"
* value 1..
* value ^short = "EMALocID"

Profile: CHIDMPGLNIdentifier
Parent: Identifier
Id: ch-idmp-gln-identifier
Title: "CH IDMP GLN Identifier"
Description: "FHIR R5 representation of the GLN (Global Location Number) Identifier, based on the CH Core GLN Identifier profile (http://fhir.ch/ig/ch-core/StructureDefinition/ch-core-gln-identifier). This profile is intended to be replaced by the corresponding CH Core profile once an FHIR R5 version becomes available."
* system 1..
* system = "urn:oid:2.51.1.3" (exactly)
* system ^short = "GLNID"
* value 1..
* value ^short = "GLNID"
* value obeys gln-length
* value obeys gln-modulus-10

Invariant: gln-length
Description: "The GLN SHALL consist of exactly 13 digits."
Severity: #warning
Expression: "matches('^[0-9]{13}$')"

Invariant: gln-modulus-10
Description: "The GLN SHALL have a valid GS1 Modulo 10 check digit."
Severity: #warning
Expression: "length() = 13 implies (((10 - ((substring(0,1).toInteger() + substring(2,1).toInteger() + substring(4,1).toInteger() + substring(6,1).toInteger() + substring(8,1).toInteger() + substring(10,1).toInteger() + 3 * (substring(1,1).toInteger() + substring(3,1).toInteger() + substring(5,1).toInteger() + substring(7,1).toInteger() + substring(9,1).toInteger() + substring(11,1).toInteger())) mod 10)) mod 10) = substring(12,1).toInteger())"

// ------------------------------- Authorization.identifier ------------------------------- //

//Profile: SMCIdentifier
//Parent: Identifier
//Id: ch-SMC-authorization-identifier
//Title: "Marketing Authorization Identifier"
//Description: "Identifier holding the SMC Authorisation Number"
//* system 1..
//* system = "urn:oid:2.16.756.5" (exactly)
//* system ^short = "MarketingAuthorizationNumber"
//* value 1..
//* value ^short = "MarketingAuthorizationNumber"
