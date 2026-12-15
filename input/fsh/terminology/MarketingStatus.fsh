ValueSet: ChRefdataMarketingStatusVS
Id: ch-Refdata-marketing-status
Title: "CH Refdata - Marketing Status ValueSet"
Description: "Value Set for the Marketingstatus from Refdata"
* ^experimental = false
* include codes from system ChRefdataMarketingStatusCS

CodeSystem: ChRefdataMarketingStatusCS
Id: ch-Refdata-marketing-status
Title: "CH Refdata - Marketing Status CodeSystem"
Description: "CH - Standard Terms used in Switzerland (aggregations of codes of ValueSets Vermarktungsstatus)"
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete

* ^concept[+].code = #756002026001
* ^concept[=].display = "Not marketed"
* ^concept[=].designation[+].language = #de
* ^concept[=].designation[=].use.system = $sct
* ^concept[=].designation[=].use.code = #900000000000003001
* ^concept[=].designation[=].use.display = "Fully specified name"
* ^concept[=].designation[=].value = "Ausser Handel"
* ^concept[=].designation[+].language = #de
* ^concept[=].designation[=].use.system = $sct"
* ^concept[=].designation[=].use.code = #900000000000013009
* ^concept[=].designation[=].use.display = "Synonym"
* ^concept[=].designation[=].value = "aH"

* ^concept[+].code = #756002026002
* ^concept[=].display = "Marketed"
* ^concept[=].designation[+].language = #de
* ^concept[=].designation[=].use.system = $sct
* ^concept[=].designation[=].use.code = #900000000000003001
* ^concept[=].designation[=].use.display = "Fully specified name"
* ^concept[=].designation[=].value = "Im Handel"
* ^concept[=].designation[+].language = #de
* ^concept[=].designation[=].use.system = $sct
* ^concept[=].designation[=].use.code = #900000000000013009
* ^concept[=].designation[=].use.display = "Synonym"
* ^concept[=].designation[=].value = "iH"
