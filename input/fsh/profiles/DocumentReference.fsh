Profile: CHIDMPDocumentReference
Parent: DocumentReference
Id: ch-idmp-documentreference
Title: "CH IDMP DocumentReference"
Description: "Profile of the DocumentReference resource for representing professional information and patient information as attachments."
* . ^short = "CH IDMP DocumentReference"

// (Attached socument) Type
* type 1..
* type from ChSMCAttachedDocumentTypeVS (required)

* content.attachment.url 1..