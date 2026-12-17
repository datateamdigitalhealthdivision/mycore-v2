CodeSystem: FacilityTypeMyCore
Id: facility-type-my-core
Title: "MOH Healthcare Facility Type"
Description: "NATIONAL. MOH-maintained classification of healthcare facility types. No international code system covers the Malaysian facility taxonomy (Klinik Desa, Klinik 1 Malaysia, Klinik Kesihatan Ibu dan Anak and the rest)."
* ^language = #en
* ^extension.url = "http://hl7.org/fhir/StructureDefinition/cqf-knowledgeRepresentationLevel"
* ^extension.valueCode = #executable
* ^url = "https://standards.moh.gov.my/fhir/my-core/CodeSystem/facility-type-my-core"
* ^version = "2.2.0"
* ^status = #active
* ^experimental = false
* ^publisher = "Data Team, Digital Health Division, Ministry of Health Malaysia"
* ^caseSensitive = true
* ^content = #complete
* ^property[0].code = #definition
* ^property[=].description = "Definition"
* ^property[=].type = #string
* ^property[+].code = #display
* ^property[=].uri = "http://terminology.hl7.org/CodeSystem/designation-usage|display"
* ^property[=].description = "Display"
* ^property[=].type = #string
* ^valueSet = "https://standards.moh.gov.my/fhir/my-core/ValueSet/facility-type-my-core-vs"
* #cawangan-farmasi-logistik "Cawangan Farmasi Logistik" "Facility type \"Cawangan Farmasi Logistik\" as recorded in the MOH public facility register (register category: Pejabat Farmasi)."
* #hospital-major-specialist "Major Specialist Hospital" "MOH hospital providing a broad range of specialist clinical services."
* #hospital-minor-specialist "Minor Specialist Hospital" "MOH hospital providing a limited range of specialist clinical services."
* #hospital-non-specialist "Non-Specialist Hospital" "MOH hospital providing inpatient care without resident specialist services."
* #hospital-pengajar "Hospital Pengajar" "Facility type \"Hospital Pengajar\" as recorded in the MOH public facility register (register category: Hospital)."
* #hospital-tentera "Hospital Tentera" "Facility type \"Hospital Tentera\" as recorded in the MOH public facility register (register category: Hospital)."
* #ilkkm "ILKKM" "Facility type \"ILKKM\" as recorded in the MOH public facility register (register category: Institusi)."
* #jabatan-kesihatan-negeri "Jabatan Kesihatan Negeri" "Facility type \"Jabatan Kesihatan Negeri\" as recorded in the MOH public facility register (register category: Jabatan Kesihatan Negeri)."
* #klinik-1-malaysia "Klinik 1 Malaysia" "Community clinic established under the Klinik 1Malaysia programme, providing basic outpatient care in urban areas."
* #klinik-desa "Klinik Desa" "Rural health clinic staffed by a community nurse, providing maternal, child and basic outpatient care."
* #klinik-kesihatan "Klinik Kesihatan" "Government health clinic providing primary care, public health and maternal and child health services."
* #klinik-kesihatan-ibu-anak "Klinik Kesihatan Ibu dan Anak" "Health clinic providing maternal and child health services."
* #klinik-komuniti "Klinik Komuniti" "Community clinic providing outpatient primary care services."
* #klinik-pergigian-di-hospital "Klinik Pergigian di Hospital" "Facility type \"Klinik Pergigian di Hospital\" as recorded in the MOH public facility register (register category: Klinik Pergigian)."
* #klinik-pergigian-di-institusi-lain "Klinik Pergigian di Institusi Lain" "Facility type \"Klinik Pergigian di Institusi Lain\" as recorded in the MOH public facility register (register category: Klinik Pergigian)."
* #klinik-pergigian-di-klinik-kesihatan "Klinik Pergigian di Klinik Kesihatan" "Facility type \"Klinik Pergigian di Klinik Kesihatan\" as recorded in the MOH public facility register (register category: Klinik Pergigian)."
* #klinik-pergigian-di-klinik-kesihatan-ibu-dan-anak "Klinik Pergigian di Klinik Kesihatan Ibu dan Anak (KKIA)" "Facility type \"Klinik Pergigian di Klinik Kesihatan Ibu dan Anak (KKIA)\" as recorded in the MOH public facility register (register category: Klinik Pergigian)."
* #klinik-pergigian-di-klinik-komuniti "Klinik Pergigian di Klinik Komuniti" "Facility type \"Klinik Pergigian di Klinik Komuniti\" as recorded in the MOH public facility register (register category: Klinik Pergigian)."
* #klinik-pergigian-di-rtc "Klinik Pergigian di RTC" "Facility type \"Klinik Pergigian di RTC\" as recorded in the MOH public facility register (register category: Klinik Pergigian)."
* #klinik-pergigian-di-utc "Klinik Pergigian di UTC" "Facility type \"Klinik Pergigian di UTC\" as recorded in the MOH public facility register (register category: Klinik Pergigian)."
* #klinik-pergigian-sekolah "Klinik Pergigian Sekolah (Pusat Pergigian Sekolah)" "Facility type \"Klinik Pergigian Sekolah (Pusat Pergigian Sekolah)\" as recorded in the MOH public facility register (register category: Klinik Pergigian)."
* #klinik-pergigian-sekolah-menengah "Klinik Pergigian Sekolah Menengah" "Facility type \"Klinik Pergigian Sekolah Menengah\" as recorded in the MOH public facility register (register category: Klinik Pergigian)."
* #klinik-pergigian-sekolah-rendah "Klinik Pergigian Sekolah Rendah" "Facility type \"Klinik Pergigian Sekolah Rendah\" as recorded in the MOH public facility register (register category: Klinik Pergigian)."
* #klinik-pergigian-standalone "Klinik Pergigian (Standalone)" "Facility type \"Klinik Pergigian (Standalone)\" as recorded in the MOH public facility register (register category: Klinik Pergigian)."
* #makmal-keselamatan-dan-kualiti-makanan "Makmal Keselamatan dan Kualiti Makanan" "Facility type \"Makmal Keselamatan dan Kualiti Makanan\" as recorded in the MOH public facility register (register category: Makmal)."
* #makmal-kesihatan-awam "Makmal Kesihatan Awam" "Facility type \"Makmal Kesihatan Awam\" as recorded in the MOH public facility register (register category: Makmal)."
* #mentari "MENTARI" "Facility type \"MENTARI\" as recorded in the MOH public facility register (register category: Lain-Lain)."
* #pejabat-farmasi-bahagian "Pejabat Farmasi Bahagian" "Facility type \"Pejabat Farmasi Bahagian\" as recorded in the MOH public facility register (register category: Pejabat Farmasi)."
* #pejabat-farmasi-bekalan "Pejabat Farmasi Bekalan" "Facility type \"Pejabat Farmasi Bekalan\" as recorded in the MOH public facility register (register category: Pejabat Farmasi)."
* #pejabat-kesihatan "Pejabat Kesihatan" "Facility type \"Pejabat Kesihatan\" as recorded in the MOH public facility register (register category: Pejabat Kesihatan)."
* #pejabat-kesihatan-bahagian "Pejabat Kesihatan Bahagian" "Facility type \"Pejabat Kesihatan Bahagian\" as recorded in the MOH public facility register (register category: Pejabat Kesihatan)."
* #pejabat-kesihatan-daerah "Pejabat Kesihatan Daerah" "Facility type \"Pejabat Kesihatan Daerah\" as recorded in the MOH public facility register (register category: Pejabat Kesihatan)."
* #pejabat-kesihatan-kawasan "Pejabat Kesihatan Kawasan" "Facility type \"Pejabat Kesihatan Kawasan\" as recorded in the MOH public facility register (register category: Pejabat Kesihatan)."
* #pejabat-kesihatan-pergigian "Pejabat Kesihatan Pergigian" "Facility type \"Pejabat Kesihatan Pergigian\" as recorded in the MOH public facility register (register category: Pejabat Kesihatan Pergigian)."
* #pejabat-kesihatan-pergigian-bahagian "Pejabat Kesihatan Pergigian Bahagian" "Facility type \"Pejabat Kesihatan Pergigian Bahagian\" as recorded in the MOH public facility register (register category: Pejabat Kesihatan Pergigian)."
* #pejabat-kesihatan-pergigian-daerah "Pejabat Kesihatan Pergigian Daerah" "Facility type \"Pejabat Kesihatan Pergigian Daerah\" as recorded in the MOH public facility register (register category: Pejabat Kesihatan Pergigian)."
* #pejabat-kesihatan-pergigian-kawasan "Pejabat Kesihatan Pergigian Kawasan" "Facility type \"Pejabat Kesihatan Pergigian Kawasan\" as recorded in the MOH public facility register (register category: Pejabat Kesihatan Pergigian)."
* #pusat-darah "Pusat Darah" "Facility type \"Pusat Darah\" as recorded in the MOH public facility register (register category: Lain-Lain)."
* #special-medical-institution "Special Medical Institution" "MOH institution providing a defined specialist service outside the general hospital network."
* #state-hospital "State Hospital" "MOH hospital designated as the principal referral hospital for a state."
* #unknown "Not Known" "Facility type not recorded in the source register."
* #wellness-hub "Wellness Hub" "Facility type \"Wellness Hub\" as recorded in the MOH public facility register (register category: Pusat Promosi Kesihatan)."
