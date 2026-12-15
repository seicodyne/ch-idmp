// Marketing Authorisation Holder
// Astellas Pharma AG
Instance: holder-Astellas-Pharma-AG
InstanceOf: CHIDMPOrganization
Usage: #example
Description: "Marketing Authorisation Holder (MAH) used in this Implementation Guide."
* identifier[+].system = "https://www.swissmedic.ch/fhir/identifier/locations" // This is a placeholder system ID, the system ID for location identifier in Switzerland is not yet defined by Swissmedic
* identifier[=].value = "01100869"
* identifier[+].system = "http://spor.ema.europa.eu/v1/locations"
* identifier[=].value = "100010745"
* identifier[+].system = "urn:oid:2.51.1.3"
* identifier[=].value = "7601001000964"
* name = "Astellas Pharma AG"

// Example AG
Instance: holder-Example-AG
InstanceOf: CHIDMPOrganization
Usage: #example
Description: "Example company used for illustrative purposes in this Implementation Guide."
* identifier[+].system = "https://www.swissmedic.ch/fhir/identifier/locations" // This is a placeholder system ID, the system ID for location identifier in Switzerland is not yet defined by Swissmedic
* identifier[=].value = "12345678"
* identifier[+].system = "http://spor.ema.europa.eu/v1/locations"
* identifier[=].value = "0123456789"
* identifier[+].system = "urn:oid:2.51.1.3"
* identifier[=].value = "7601123456789"
* name = "Example AG"

// Regulator
// Swissmedic
Instance: regulator-SMC
InstanceOf: CHIDMPOrganization
Usage: #example
Description: "Swissmedic, the competent authority for the authorisation and supervision of therapeutic products in Switzerland."
* identifier[+].system = "http://spor.ema.europa.eu/v1/locations"
* identifier[=].value = "100010911"
* identifier[+].system = "urn:oid:2.51.1.3"
* identifier[=].value = "7601001398511"
* name = "SMC"