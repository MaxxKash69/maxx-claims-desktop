INSERT INTO users (id, email, password_hash, name, role, created_at) VALUES ('fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 'drjaredshelton@icloud.com', '$2b$10$xY5WWSakK0zmD8Ll/Wl/eu1ZfVR2U3UTaPKPY6afLd4.44Mm9Cila', 'Jared Shelton', 'owner', 1780033118) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('bcc12631-87ff-4461-853f-11d710ace59a', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '91ee0527-e140-45f4-aaf6-0bd3dd496c6b343e682e-05c8-4d95-9ec8-5a5440f90322', 1782625149) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('49b0709c-5fc6-452c-8938-a4fdc3ec7cbf', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 'c7534464-0b38-412f-8eab-a98441f3f2aae4f0c51d-f62b-47e5-984e-46804f9045a3', 1782626260) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('ddd8d43f-6ac7-4572-ac85-3c55c99d7440', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '1b86d6eb-27d0-4035-a959-7aa99080c49e4621ddb3-511c-4c2a-9541-40c118911bc9', 1782635512) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('424fc898-2418-46f3-9a0b-8662f36bd87a', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '52b69a6b-b652-45be-af8e-2f94b9ace88d094a0e27-76ee-4592-851c-fb181b4fa68a', 1783070426) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('d2bfe4ea-d94d-426c-bd98-4e8d4243c67c', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 'cdb169f7-a511-4d40-a2f4-d795e9f292035095c0dc-5fa4-45ba-b1c2-d8f1176a632b', 1783071787) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('0a8c05ac-8a18-40ff-8bab-a9dd31998857', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '59cf6872-0134-40d3-936c-4f2e13fcb025b808136c-c219-4379-ad29-10175b594da0', 1783071996) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('3a7e53ce-6f93-4732-9097-6596ed8caf8f', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '84f39ee1-62b4-4ebb-bafe-f90508f0ababdcb7c840-089a-45a5-b91d-85ec45775a97', 1783072099) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('0ece5e46-ce20-4453-b381-c0029d08ef70', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '51c6eea0-334e-40e5-a6a2-39b830b576ab82c25d46-b443-4209-969a-a0d982c39924', 1783072178) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('028f5183-6c76-4e91-8686-36857e1e51a7', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '74c9769c-dbcf-487b-ac05-e3f3a674896664cfd350-f0ad-4f13-92f6-0e92920f94de', 1783072198) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('68c24f53-b15f-4065-bedd-87f459664f89', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 'd198480a-297f-4c8c-b705-f9e9995f53fc6a03e22f-4193-4b42-ac57-261de4919497', 1783072270) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('3929e95b-4e8a-48af-94d7-fb4dc24a363d', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '01f98fb6-70cd-415a-8a03-f5d5741eb27c01e17002-982c-4f78-8709-20dae75c44b4', 1783072313) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('d713b91d-b394-4dd6-9947-95e79b4c5ff6', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 'bc430ec6-ad4e-4118-a133-1615f6a119da22767c6b-bc98-457f-bea0-a97f8261d978', 1783585467) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('9a22da43-cb4a-4c7c-8696-cc5f9c1b39b6', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 'a9e77f6e-5163-4f64-9344-499d10fe448613a937a3-17d4-433b-b2fc-c535d78c108d', 1783585511) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('410c020f-c89a-4a0f-83f0-4cd05297d63f', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '6240c33e-ea4f-48cc-8c15-4f6b3bcd2744a5e1c591-567f-4379-957a-c4b2d4a1c698', 1783585598) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('9e286491-bc2a-4640-b498-f45d92a84471', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '9f403353-eb07-4414-a775-b4ac1f00936d82cbb364-b0d1-43c5-a576-687539b4cc17', 1783585699) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('176e298a-1de0-493c-8932-245c94748d65', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '79306113-06a2-4b29-a30d-4ae910bb9f578fd7c8af-dafd-47a6-b230-74df5a850d3d', 1783585789) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('f6a84a07-8a55-4504-afa2-d73821ff9274', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '6ffa7398-3a0d-41a0-99b0-11d902a3b49d2ef5ed6c-0c09-45d8-ae95-2601a0a9a406', 1783636003) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('dc47d9cb-9da8-4687-9161-4e9108ebac0e', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 'd72b8fa8-4d72-45b3-aad7-b32450cdd676cce05546-bf8a-4a3c-be0c-3d22109c33ef', 1783636030) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('7f2c657a-b66d-4dfb-8e26-ba90160caff9', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '18903248-ae4e-4a60-995b-5517d8ee5973ccd33f58-01b9-4cfa-846b-4af0e349ed1a', 1783636105) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('1f400328-9dea-427b-b05e-24abd1b57d7d', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 'cf8748dd-2031-46a6-9264-1cf2fe7cc2137e26a2dd-6ed9-44fb-baca-72dc6e421dfa', 1783636325) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('8eee5dec-ed16-4939-bfc4-20754d14943b', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '292cd7e9-be08-4a3b-bb5a-85e55203c31be15ac95a-494b-4bbe-b2a9-470b2ad25596', 1783636421) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('f29591ef-17c0-4d83-90c4-c0d94a12fae0', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '3597b1b2-d406-4093-9471-b1e1c10dc594b247dd17-2ead-4e22-a9c8-d67e7787e261', 1783636675) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('9e6fc97f-c349-4918-875a-47f02691df1d', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '43c22467-3072-4c2d-ae31-14d98052a4096d5b314b-b7fe-420d-84f6-fa146c5885ad', 1786441627) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('39c907c7-2123-400f-aa48-8391c9aef091', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '6c0d1f53-d3d8-4f98-bf72-f8c44283a197d2134b27-0a33-4ec8-8dfb-c74678e0355e', 1786441958) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('c3c29e21-f457-47e3-9d30-6b7f40fcf6cd', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '7d4d1dcb-df75-4d52-b8f5-216db9468ed41ef40c21-733a-4b5d-a731-d0c5ed0f1049', 1786442036) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('859355fa-ccd8-4243-930a-b29c2a9ddf7e', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 'e41452b0-589c-4179-976d-7c521419f8d9dcbc6065-c1f8-4ff0-94cb-5af40f5f3b36', 1786746890) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('fd4a3c81-0db0-45bd-9629-8a909838817a', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '601ecd1f-3ef6-4e46-b902-e97f9c098e5b90d02f9e-1c2d-404a-aefb-2928a8fb6d51', 1786747544) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('6cc37f7e-fe42-4555-b067-019981c7cf3c', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 'ea4c0539-fdac-4aee-b2a8-c08f6c1bfd834da5c2b1-51ee-45c3-a10b-59c08b4048a7', 1786747694) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('0ab743fd-eb3f-4207-9d07-0d5b60f87509', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '4c5c949d-0441-42e6-a415-4beb2fb46ca913768df3-c1b2-4f15-ae9c-98d6bf20da17', 1786748160) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('e9599917-be83-4050-8961-30463bda6406', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', '16980d8a-303d-455d-9a56-8b8679e2afb357e3046e-1565-46ef-bc96-e4d68d9252f3', 1786748171) ON CONFLICT (id) DO NOTHING;
INSERT INTO sessions (id, user_id, token, expires_at) VALUES ('d75efbe6-5a02-4bcc-9e25-a26c3fd9692e', 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 'cb694817-5f5d-4952-ab1f-589a073fb9520e9b5ea9-d971-4437-8763-110d5a3a7555', 1786748177) ON CONFLICT (id) DO NOTHING;
INSERT INTO claims (id, insured_name, carrier, claim_number, policy_number, adjuster_name, adjuster_email, adjuster_phone, property_address, property_city, property_state, property_zip, latitude, longitude, date_of_loss, type_of_loss, carrier_rcv, carrier_acv, deductible, net_claim, revised_rcv, additional_recovery, status, adjuster_report_path, supplement_pdf_path, created_by, created_at, updated_at, notes) VALUES ('377ce317-c40e-4f9c-8fa8-161e428f19ea', 'James Patterson', 'State Farm', 'SF-2024-9281', 'POL-44827', 'Megan Cole', 'megan@statefarm.example', '918-555-0144', '4218 E 71st St', 'Tulsa', 'OK', '74136', 36.1539, -95.9928, '2024-03-14', 'Hail', 28450.12, 22100.55, 1500, 20600.55, 31200, 2749.88, 'in_review', NULL, NULL, 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 1780033167, 1780993484, 'Multiple slope damage. South-facing roof shows wind uplift.') ON CONFLICT (id) DO NOTHING;
INSERT INTO claims (id, insured_name, carrier, claim_number, policy_number, adjuster_name, adjuster_email, adjuster_phone, property_address, property_city, property_state, property_zip, latitude, longitude, date_of_loss, type_of_loss, carrier_rcv, carrier_acv, deductible, net_claim, revised_rcv, additional_recovery, status, adjuster_report_path, supplement_pdf_path, created_by, created_at, updated_at, notes) VALUES ('f1924e63-0e0a-4611-b721-d58993cb0ed1', 'Alex Morgan', 'Allstate', 'ALS-77119', 'P-22817', 'Brad Lee', 'brad.lee@allstate.example', NULL, '1102 S Birmingham Pl', 'Tulsa', 'OK', '74104', NULL, NULL, '2024-04-02', 'Wind', 19800, 16200, 1000, 15200, NULL, NULL, 'submitted', NULL, NULL, 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 1780033167, 1780033167, NULL) ON CONFLICT (id) DO NOTHING;
INSERT INTO claims (id, insured_name, carrier, claim_number, policy_number, adjuster_name, adjuster_email, adjuster_phone, property_address, property_city, property_state, property_zip, latitude, longitude, date_of_loss, type_of_loss, carrier_rcv, carrier_acv, deductible, net_claim, revised_rcv, additional_recovery, status, adjuster_report_path, supplement_pdf_path, created_by, created_at, updated_at, notes) VALUES ('1ff6b9dd-4cc3-41f3-bc38-267c23ee0bf5', 'Carlos Diaz', 'Farmers', 'FRM-3892', 'F-99812', NULL, NULL, NULL, '7211 NW 92nd St', 'Oklahoma City', 'OK', '73132', NULL, NULL, '2024-02-21', 'Hail', 42150.1, 31200, 2500, NULL, 48900, 6749.9, 'supplement_built', NULL, NULL, 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 1780033167, 1780033167, NULL) ON CONFLICT (id) DO NOTHING;
INSERT INTO settings (key, value) VALUES ('default_map_style', 'hybrid') ON CONFLICT (key) DO NOTHING;
INSERT INTO settings (key, value) VALUES ('maptiler_key', 'Vz1NrgM9zye2HA8SGsSg') ON CONFLICT (key) DO NOTHING;
INSERT INTO claim_defense_packages (id, claim_id, status, qc_passed, created_by, created_at, executive_summary, dispute_matrix_json, variance_report_json, qc_audit_json) VALUES ('fce8808d-3ac2-45ef-98eb-4fb4535426e8', NULL, 'complete', false, 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 1781044003, 'This Claim Defense package analyzes 1 uploaded document(s). 1 dispute area(s) were identified through deterministic keyword analysis: Manual review required. The QC audit FAILED: automated verification of code citations, statutes, ordinances, and manufacturer requirements is not enabled, so the package is blocked from export. A licensed adjuster/contractor must verify all supporting authority manually before this package may be sent to the carrier.', '[{"id":"D1","category":"Manual review required","carrierPosition":"No recognizable dispute keywords were detected in the uploaded documents.","contractorPosition":"A licensed adjuster/contractor must review the documents manually to identify disputes.","supportingEvidence":"Automated keyword extraction returned no matches. This does not mean no dispute exists.","applicableCode":"","manufacturerReq":"","requestedRevision":"Manual review required before generating a carrier response."}]', '{"hasContractorEstimate":false,"lines":[{"item":"Line-by-line variance","carrierValue":"—","contractorValue":"—","variance":"—","note":"PLACEHOLDER: No contractor estimate uploaded. Upload a contractor/Xactimate estimate to generate a true line-by-line variance."}],"opBase":null,"opOverhead":null,"opProfit":null,"note":"No contractor estimate uploaded — variance is a placeholder pending contractor documents."}', '{"passed":false,"checks":[{"key":"code_citation_exists","label":"Every code citation exists & is verified","passed":false,"detail":"Automated code citation verification is not enabled — no verified building-code database is connected. A licensed adjuster/contractor must verify all code citations manually."},{"key":"statute_exists","label":"Every statute exists & is verified","passed":false,"detail":"No verified statute database is connected. Statutory references must be manually verified."},{"key":"ordinance_exists","label":"Every ordinance exists & is verified","passed":false,"detail":"No verified ordinance database is connected. Local ordinances must be manually verified."},{"key":"manufacturer_req_exists","label":"Every manufacturer requirement exists & is verified","passed":false,"detail":"No verified manufacturer specification database is connected. Manufacturer requirements must be manually verified against published installation manuals."},{"key":"quantity_correct","label":"Every quantity calculation is correct","passed":true,"detail":"No monetary base detected; no quantity math performed."},{"key":"line_item_supported","label":"Every line item is supported","passed":false,"detail":"Line items cannot be confirmed as supported without verified authority. Manual review required."},{"key":"no_unsupported_claim","label":"No unsupported claim exists","passed":false,"detail":"Disputes are present but lack verified supporting authority (code/manufacturer columns are blank). They are therefore currently unsupported pending verification."},{"key":"no_fabricated_authority","label":"No fabricated authority exists","passed":true,"detail":"PASS — the system did not fabricate any code, statute, ordinance, or manufacturer authority. All authority columns are intentionally blank pending manual verification."},{"key":"no_speculative_pricing","label":"No speculative pricing exists","passed":true,"detail":"PASS — no pricing was invented. Pricing fields are sourced from linked claim data or flagged ''VERIFICATION REQUIRED''."}],"blockingReason":"QC AUDIT FAILED — package blocked from export. Automated code/statute/ordinance/manufacturer verification is not yet enabled. Manual review by a licensed adjuster/contractor is required before sending to carrier."}') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_packages (id, claim_id, status, qc_passed, created_by, created_at, executive_summary, dispute_matrix_json, variance_report_json, qc_audit_json) VALUES ('d090c119-e99f-495f-973f-ec46192b6d6a', NULL, 'complete', false, 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 1781044105, 'This Claim Defense package analyzes 1 uploaded document(s). 1 dispute area(s) were identified through deterministic keyword analysis: Manual review required. The QC audit FAILED: automated verification of code citations, statutes, ordinances, and manufacturer requirements is not enabled, so the package is blocked from export. A licensed adjuster/contractor must verify all supporting authority manually before this package may be sent to the carrier.', '[{"id":"D1","category":"Manual review required","carrierPosition":"No recognizable dispute keywords were detected in the uploaded documents.","contractorPosition":"A licensed adjuster/contractor must review the documents manually to identify disputes.","supportingEvidence":"Automated keyword extraction returned no matches. This does not mean no dispute exists.","applicableCode":"","manufacturerReq":"","requestedRevision":"Manual review required before generating a carrier response."}]', '{"hasContractorEstimate":false,"lines":[{"item":"Line-by-line variance","carrierValue":"—","contractorValue":"—","variance":"—","note":"PLACEHOLDER: No contractor estimate uploaded. Upload a contractor/Xactimate estimate to generate a true line-by-line variance."}],"opBase":null,"opOverhead":null,"opProfit":null,"note":"No contractor estimate uploaded — variance is a placeholder pending contractor documents."}', '{"passed":false,"checks":[{"key":"code_citation_exists","label":"Every code citation exists & is verified","passed":false,"detail":"Automated code citation verification is not enabled — no verified building-code database is connected. A licensed adjuster/contractor must verify all code citations manually."},{"key":"statute_exists","label":"Every statute exists & is verified","passed":false,"detail":"No verified statute database is connected. Statutory references must be manually verified."},{"key":"ordinance_exists","label":"Every ordinance exists & is verified","passed":false,"detail":"No verified ordinance database is connected. Local ordinances must be manually verified."},{"key":"manufacturer_req_exists","label":"Every manufacturer requirement exists & is verified","passed":false,"detail":"No verified manufacturer specification database is connected. Manufacturer requirements must be manually verified against published installation manuals."},{"key":"quantity_correct","label":"Every quantity calculation is correct","passed":true,"detail":"No monetary base detected; no quantity math performed."},{"key":"line_item_supported","label":"Every line item is supported","passed":false,"detail":"Line items cannot be confirmed as supported without verified authority. Manual review required."},{"key":"no_unsupported_claim","label":"No unsupported claim exists","passed":false,"detail":"Disputes are present but lack verified supporting authority (code/manufacturer columns are blank). They are therefore currently unsupported pending verification."},{"key":"no_fabricated_authority","label":"No fabricated authority exists","passed":true,"detail":"PASS — the system did not fabricate any code, statute, ordinance, or manufacturer authority. All authority columns are intentionally blank pending manual verification."},{"key":"no_speculative_pricing","label":"No speculative pricing exists","passed":true,"detail":"PASS — no pricing was invented. Pricing fields are sourced from linked claim data or flagged ''VERIFICATION REQUIRED''."}],"blockingReason":"QC AUDIT FAILED — package blocked from export. Automated code/statute/ordinance/manufacturer verification is not yet enabled. Manual review by a licensed adjuster/contractor is required before sending to carrier."}') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_packages (id, claim_id, status, qc_passed, created_by, created_at, executive_summary, dispute_matrix_json, variance_report_json, qc_audit_json) VALUES ('e6b83250-878c-4659-b566-5c4d7a0d0a09', NULL, 'complete', false, 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 1781044332, 'This Claim Defense package analyzes 1 uploaded document(s). 10 dispute area(s) were identified through deterministic keyword analysis: Coverage Denial, Reduced Quantity / Scope, Depreciation, Matching, Overhead & Profit (O&P), Code / Permit, Flashing, Ventilation, Pricing, Labor / Access / Waste. An O&P base of $24,500 was identified (overhead $2,450, profit $2,450). The QC audit FAILED: automated verification of code citations, statutes, ordinances, and manufacturer requirements is not enabled, so the package is blocked from export. A licensed adjuster/contractor must verify all supporting authority manually before this package may be sent to the carrier.', '[{"id":"D1","category":"Coverage Denial","carrierPosition":"Carrier denied or excluded coverage for the disputed scope.","contractorPosition":"Contractor asserts the loss/scope is covered and required for proper restoration.","supportingEvidence":"Detected in uploaded documents: \"…RESERVATION OF RIGHTS / PARTIAL DENIAL LETTER Dear Insured, After review, the carrier has denied coverage for th…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Reverse denial and include disputed scope in the estimate.","sourceSnippet":"RESERVATION OF RIGHTS / PARTIAL DENIAL LETTER Dear Insured, After review, the carrier has denied coverage for th"},{"id":"D2","category":"Reduced Quantity / Scope","carrierPosition":"Carrier reduced quantities or omitted line items from the estimate.","contractorPosition":"Contractor''s measured scope reflects the actual quantities required.","supportingEvidence":"Detected in uploaded documents: \"…RESERVATION OF RIGHTS / PARTIAL DENIAL LETTER Dear Insured, After review, the carrier has denied coverag…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Restore reduced/omitted quantities to measured values.","sourceSnippet":"RESERVATION OF RIGHTS / PARTIAL DENIAL LETTER Dear Insured, After review, the carrier has denied coverag"},{"id":"D3","category":"Depreciation","carrierPosition":"Carrier applied depreciation reducing the recoverable amount.","contractorPosition":"Recoverable depreciation is owed upon completion of replacement.","supportingEvidence":"Detected in uploaded documents: \"…olicy. We have reduced the quantity of shingles and applied depreciation to arrive at actual cash value (ACV). Overhead and profit (O&P) is…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Release recoverable depreciation per the replacement-cost provision.","sourceSnippet":"olicy. We have reduced the quantity of shingles and applied depreciation to arrive at actual cash value (ACV). Overhead and profit (O&P) is"},{"id":"D4","category":"Matching","carrierPosition":"Carrier declined to pay for matching of adjacent materials.","contractorPosition":"Reasonable matching is required to restore pre-loss uniform appearance.","supportingEvidence":"Detected in uploaded documents: \"…ot warranted on this single-trade loss. We will not pay for matching of undamaged slopes. Flashing reuse is acceptable. Ridge ventilation wa…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include matching scope per applicable matching provision.","sourceSnippet":"ot warranted on this single-trade loss. We will not pay for matching of undamaged slopes. Flashing reuse is acceptable. Ridge ventilation wa"},{"id":"D5","category":"Overhead & Profit (O&P)","carrierPosition":"Carrier omitted or denied general contractor overhead and profit.","contractorPosition":"Project complexity and trade count warrant O&P.","supportingEvidence":"Detected in uploaded documents: \"…applied depreciation to arrive at actual cash value (ACV). Overhead and profit (O&P) is not warranted on this single-trade loss. We will no…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Add 10% overhead and 10% profit on the qualifying base.","sourceSnippet":"applied depreciation to arrive at actual cash value (ACV). Overhead and profit (O&P) is not warranted on this single-trade loss. We will no"},{"id":"D6","category":"Code / Permit","carrierPosition":"Carrier disputed code-upgrade or permit-related items.","contractorPosition":"Code-required upgrades and permits are mandatory for compliant restoration.","supportingEvidence":"Detected in uploaded documents: \"…cceptable. Ridge ventilation was omitted from the estimate. Permit and code upgrade costs are excluded. The unit pricing reflects prevailing…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include code-upgrade and permit costs (CITATION VERIFICATION REQUIRED).","sourceSnippet":"cceptable. Ridge ventilation was omitted from the estimate. Permit and code upgrade costs are excluded. The unit pricing reflects prevailing"},{"id":"D7","category":"Flashing","carrierPosition":"Carrier omitted or reduced flashing replacement.","contractorPosition":"Flashing must be replaced, not reused, during roof replacement.","supportingEvidence":"Detected in uploaded documents: \"…ade loss. We will not pay for matching of undamaged slopes. Flashing reuse is acceptable. Ridge ventilation was omitted from the estimate. P…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include replacement of step, counter, and apron flashing.","sourceSnippet":"ade loss. We will not pay for matching of undamaged slopes. Flashing reuse is acceptable. Ridge ventilation was omitted from the estimate. P"},{"id":"D8","category":"Ventilation","carrierPosition":"Carrier omitted or reduced ventilation components.","contractorPosition":"Ventilation components are required by code and manufacturer warranty.","supportingEvidence":"Detected in uploaded documents: \"…ng of undamaged slopes. Flashing reuse is acceptable. Ridge ventilation was omitted from the estimate. Permit and code upgrade costs are exc…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include ridge/intake ventilation per code & manufacturer (VERIFICATION REQUIRED).","sourceSnippet":"ng of undamaged slopes. Flashing reuse is acceptable. Ridge ventilation was omitted from the estimate. Permit and code upgrade costs are exc"},{"id":"D9","category":"Pricing","carrierPosition":"Carrier applied pricing below prevailing market rates.","contractorPosition":"Pricing should reflect current prevailing market unit costs.","supportingEvidence":"Detected in uploaded documents: \"…imate. Permit and code upgrade costs are excluded. The unit pricing reflects prevailing market rates. Tear-off labor and steep/two-story acc…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Correct unit pricing to current prevailing rates (VERIFICATION REQUIRED).","sourceSnippet":"imate. Permit and code upgrade costs are excluded. The unit pricing reflects prevailing market rates. Tear-off labor and steep/two-story acc"},{"id":"D10","category":"Labor / Access / Waste","carrierPosition":"Carrier reduced labor, access, waste, or detach/reset allowances.","contractorPosition":"Field conditions require the claimed labor, access, and waste factors.","supportingEvidence":"Detected in uploaded documents: \"…xcluded. The unit pricing reflects prevailing market rates. Tear-off labor and steep/two-story access charges have been reduced. Total carri…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Restore labor/access/waste/detach-reset to field-measured values.","sourceSnippet":"xcluded. The unit pricing reflects prevailing market rates. Tear-off labor and steep/two-story access charges have been reduced. Total carri"}]', '{"hasContractorEstimate":false,"lines":[{"item":"Line-by-line variance","carrierValue":"—","contractorValue":"—","variance":"—","note":"PLACEHOLDER: No contractor estimate uploaded. Upload a contractor/Xactimate estimate to generate a true line-by-line variance."}],"opBase":24500,"opOverhead":2450,"opProfit":2450,"note":"No contractor estimate uploaded — variance is a placeholder pending contractor documents."}', '{"passed":false,"checks":[{"key":"code_citation_exists","label":"Every code citation exists & is verified","passed":false,"detail":"Automated code citation verification is not enabled — no verified building-code database is connected. A licensed adjuster/contractor must verify all code citations manually."},{"key":"statute_exists","label":"Every statute exists & is verified","passed":false,"detail":"No verified statute database is connected. Statutory references must be manually verified."},{"key":"ordinance_exists","label":"Every ordinance exists & is verified","passed":false,"detail":"No verified ordinance database is connected. Local ordinances must be manually verified."},{"key":"manufacturer_req_exists","label":"Every manufacturer requirement exists & is verified","passed":false,"detail":"No verified manufacturer specification database is connected. Manufacturer requirements must be manually verified against published installation manuals."},{"key":"quantity_correct","label":"Every quantity calculation is correct","passed":true,"detail":"O&P math verified: overhead = base × 10%, profit = base × 10%, deductible applied once."},{"key":"line_item_supported","label":"Every line item is supported","passed":false,"detail":"Line items cannot be confirmed as supported without verified authority. Manual review required."},{"key":"no_unsupported_claim","label":"No unsupported claim exists","passed":false,"detail":"Disputes are present but lack verified supporting authority (code/manufacturer columns are blank). They are therefore currently unsupported pending verification."},{"key":"no_fabricated_authority","label":"No fabricated authority exists","passed":true,"detail":"PASS — the system did not fabricate any code, statute, ordinance, or manufacturer authority. All authority columns are intentionally blank pending manual verification."},{"key":"no_speculative_pricing","label":"No speculative pricing exists","passed":true,"detail":"PASS — no pricing was invented. Pricing fields are sourced from linked claim data or flagged ''VERIFICATION REQUIRED''."}],"blockingReason":"QC AUDIT FAILED — package blocked from export. Automated code/statute/ordinance/manufacturer verification is not yet enabled. Manual review by a licensed adjuster/contractor is required before sending to carrier."}') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_packages (id, claim_id, status, qc_passed, created_by, created_at, executive_summary, dispute_matrix_json, variance_report_json, qc_audit_json) VALUES ('dc20c42c-b4b3-4b78-8148-46a656a29e32', NULL, 'draft', false, 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 1781044447, NULL, NULL, NULL, NULL) ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_packages (id, claim_id, status, qc_passed, created_by, created_at, executive_summary, dispute_matrix_json, variance_report_json, qc_audit_json) VALUES ('483fafd2-ae71-4ef7-9d9d-353681d3215e', NULL, 'draft', false, 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 1781044506, NULL, NULL, NULL, NULL) ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_packages (id, claim_id, status, qc_passed, created_by, created_at, executive_summary, dispute_matrix_json, variance_report_json, qc_audit_json) VALUES ('e219a6ae-aca8-4490-a36a-d1e9b1df616b', NULL, 'complete', false, 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 1781044572, 'This Claim Defense package analyzes 1 uploaded document(s). 10 dispute area(s) were identified through deterministic keyword analysis: Coverage Denial, Reduced Quantity / Scope, Depreciation, Matching, Overhead & Profit (O&P), Code / Permit, Flashing, Ventilation, Pricing, Labor / Access / Waste. An O&P base of $24,500 was identified (overhead $2,450, profit $2,450). The QC audit FAILED: automated verification of code citations, statutes, ordinances, and manufacturer requirements is not enabled, so the package is blocked from export. A licensed adjuster/contractor must verify all supporting authority manually before this package may be sent to the carrier.', '[{"id":"D1","category":"Coverage Denial","carrierPosition":"Carrier denied or excluded coverage for the disputed scope.","contractorPosition":"Contractor asserts the loss/scope is covered and required for proper restoration.","supportingEvidence":"Detected in uploaded documents: \"…RESERVATION OF RIGHTS / PARTIAL DENIAL LETTER Dear Insured, After review, the carrier has denied coverage for th…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Reverse denial and include disputed scope in the estimate.","sourceSnippet":"RESERVATION OF RIGHTS / PARTIAL DENIAL LETTER Dear Insured, After review, the carrier has denied coverage for th"},{"id":"D2","category":"Reduced Quantity / Scope","carrierPosition":"Carrier reduced quantities or omitted line items from the estimate.","contractorPosition":"Contractor''s measured scope reflects the actual quantities required.","supportingEvidence":"Detected in uploaded documents: \"…RESERVATION OF RIGHTS / PARTIAL DENIAL LETTER Dear Insured, After review, the carrier has denied coverag…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Restore reduced/omitted quantities to measured values.","sourceSnippet":"RESERVATION OF RIGHTS / PARTIAL DENIAL LETTER Dear Insured, After review, the carrier has denied coverag"},{"id":"D3","category":"Depreciation","carrierPosition":"Carrier applied depreciation reducing the recoverable amount.","contractorPosition":"Recoverable depreciation is owed upon completion of replacement.","supportingEvidence":"Detected in uploaded documents: \"…olicy. We have reduced the quantity of shingles and applied depreciation to arrive at actual cash value (ACV). Overhead and profit (O&P) is…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Release recoverable depreciation per the replacement-cost provision.","sourceSnippet":"olicy. We have reduced the quantity of shingles and applied depreciation to arrive at actual cash value (ACV). Overhead and profit (O&P) is"},{"id":"D4","category":"Matching","carrierPosition":"Carrier declined to pay for matching of adjacent materials.","contractorPosition":"Reasonable matching is required to restore pre-loss uniform appearance.","supportingEvidence":"Detected in uploaded documents: \"…ot warranted on this single-trade loss. We will not pay for matching of undamaged slopes. Flashing reuse is acceptable. Ridge ventilation wa…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include matching scope per applicable matching provision.","sourceSnippet":"ot warranted on this single-trade loss. We will not pay for matching of undamaged slopes. Flashing reuse is acceptable. Ridge ventilation wa"},{"id":"D5","category":"Overhead & Profit (O&P)","carrierPosition":"Carrier omitted or denied general contractor overhead and profit.","contractorPosition":"Project complexity and trade count warrant O&P.","supportingEvidence":"Detected in uploaded documents: \"…applied depreciation to arrive at actual cash value (ACV). Overhead and profit (O&P) is not warranted on this single-trade loss. We will no…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Add 10% overhead and 10% profit on the qualifying base.","sourceSnippet":"applied depreciation to arrive at actual cash value (ACV). Overhead and profit (O&P) is not warranted on this single-trade loss. We will no"},{"id":"D6","category":"Code / Permit","carrierPosition":"Carrier disputed code-upgrade or permit-related items.","contractorPosition":"Code-required upgrades and permits are mandatory for compliant restoration.","supportingEvidence":"Detected in uploaded documents: \"…cceptable. Ridge ventilation was omitted from the estimate. Permit and code upgrade costs are excluded. The unit pricing reflects prevailing…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include code-upgrade and permit costs (CITATION VERIFICATION REQUIRED).","sourceSnippet":"cceptable. Ridge ventilation was omitted from the estimate. Permit and code upgrade costs are excluded. The unit pricing reflects prevailing"},{"id":"D7","category":"Flashing","carrierPosition":"Carrier omitted or reduced flashing replacement.","contractorPosition":"Flashing must be replaced, not reused, during roof replacement.","supportingEvidence":"Detected in uploaded documents: \"…ade loss. We will not pay for matching of undamaged slopes. Flashing reuse is acceptable. Ridge ventilation was omitted from the estimate. P…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include replacement of step, counter, and apron flashing.","sourceSnippet":"ade loss. We will not pay for matching of undamaged slopes. Flashing reuse is acceptable. Ridge ventilation was omitted from the estimate. P"},{"id":"D8","category":"Ventilation","carrierPosition":"Carrier omitted or reduced ventilation components.","contractorPosition":"Ventilation components are required by code and manufacturer warranty.","supportingEvidence":"Detected in uploaded documents: \"…ng of undamaged slopes. Flashing reuse is acceptable. Ridge ventilation was omitted from the estimate. Permit and code upgrade costs are exc…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include ridge/intake ventilation per code & manufacturer (VERIFICATION REQUIRED).","sourceSnippet":"ng of undamaged slopes. Flashing reuse is acceptable. Ridge ventilation was omitted from the estimate. Permit and code upgrade costs are exc"},{"id":"D9","category":"Pricing","carrierPosition":"Carrier applied pricing below prevailing market rates.","contractorPosition":"Pricing should reflect current prevailing market unit costs.","supportingEvidence":"Detected in uploaded documents: \"…imate. Permit and code upgrade costs are excluded. The unit pricing reflects prevailing market rates. Tear-off labor and steep/two-story acc…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Correct unit pricing to current prevailing rates (VERIFICATION REQUIRED).","sourceSnippet":"imate. Permit and code upgrade costs are excluded. The unit pricing reflects prevailing market rates. Tear-off labor and steep/two-story acc"},{"id":"D10","category":"Labor / Access / Waste","carrierPosition":"Carrier reduced labor, access, waste, or detach/reset allowances.","contractorPosition":"Field conditions require the claimed labor, access, and waste factors.","supportingEvidence":"Detected in uploaded documents: \"…xcluded. The unit pricing reflects prevailing market rates. Tear-off labor and steep/two-story access charges have been reduced. Total carri…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Restore labor/access/waste/detach-reset to field-measured values.","sourceSnippet":"xcluded. The unit pricing reflects prevailing market rates. Tear-off labor and steep/two-story access charges have been reduced. Total carri"}]', '{"hasContractorEstimate":false,"lines":[{"item":"Line-by-line variance","carrierValue":"—","contractorValue":"—","variance":"—","note":"PLACEHOLDER: No contractor estimate uploaded. Upload a contractor/Xactimate estimate to generate a true line-by-line variance."}],"opBase":24500,"opOverhead":2450,"opProfit":2450,"note":"No contractor estimate uploaded — variance is a placeholder pending contractor documents."}', '{"passed":false,"checks":[{"key":"code_citation_exists","label":"Every code citation exists & is verified","passed":false,"detail":"Automated code citation verification is not enabled — no verified building-code database is connected. A licensed adjuster/contractor must verify all code citations manually."},{"key":"statute_exists","label":"Every statute exists & is verified","passed":false,"detail":"No verified statute database is connected. Statutory references must be manually verified."},{"key":"ordinance_exists","label":"Every ordinance exists & is verified","passed":false,"detail":"No verified ordinance database is connected. Local ordinances must be manually verified."},{"key":"manufacturer_req_exists","label":"Every manufacturer requirement exists & is verified","passed":false,"detail":"No verified manufacturer specification database is connected. Manufacturer requirements must be manually verified against published installation manuals."},{"key":"quantity_correct","label":"Every quantity calculation is correct","passed":true,"detail":"O&P math verified: overhead = base × 10%, profit = base × 10%, deductible applied once."},{"key":"line_item_supported","label":"Every line item is supported","passed":false,"detail":"Line items cannot be confirmed as supported without verified authority. Manual review required."},{"key":"no_unsupported_claim","label":"No unsupported claim exists","passed":false,"detail":"Disputes are present but lack verified supporting authority (code/manufacturer columns are blank). They are therefore currently unsupported pending verification."},{"key":"no_fabricated_authority","label":"No fabricated authority exists","passed":true,"detail":"PASS — the system did not fabricate any code, statute, ordinance, or manufacturer authority. All authority columns are intentionally blank pending manual verification."},{"key":"no_speculative_pricing","label":"No speculative pricing exists","passed":true,"detail":"PASS — no pricing was invented. Pricing fields are sourced from linked claim data or flagged ''VERIFICATION REQUIRED''."}],"blockingReason":"QC AUDIT FAILED — package blocked from export. Automated code/statute/ordinance/manufacturer verification is not yet enabled. Manual review by a licensed adjuster/contractor is required before sending to carrier."}') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_packages (id, claim_id, status, qc_passed, created_by, created_at, executive_summary, dispute_matrix_json, variance_report_json, qc_audit_json) VALUES ('f66ba494-ea43-42d9-a0eb-07fcdcdba950', NULL, 'complete', false, 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 1781044687, 'This Claim Defense package analyzes 1 uploaded document(s). 10 dispute area(s) were identified through deterministic keyword analysis: Coverage Denial, Reduced Quantity / Scope, Depreciation, Matching, Overhead & Profit (O&P), Code / Permit, Flashing, Ventilation, Pricing, Labor / Access / Waste. An O&P base of $24,500 was identified (overhead $2,450, profit $2,450). The QC audit FAILED: automated verification of code citations, statutes, ordinances, and manufacturer requirements is not enabled, so the package is blocked from export. A licensed adjuster/contractor must verify all supporting authority manually before this package may be sent to the carrier.', '[{"id":"D1","category":"Coverage Denial","carrierPosition":"Carrier denied or excluded coverage for the disputed scope.","contractorPosition":"Contractor asserts the loss/scope is covered and required for proper restoration.","supportingEvidence":"Detected in uploaded documents: \"…RESERVATION OF RIGHTS / PARTIAL DENIAL LETTER Dear Insured, After review, the carrier has denied coverage for th…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Reverse denial and include disputed scope in the estimate.","sourceSnippet":"RESERVATION OF RIGHTS / PARTIAL DENIAL LETTER Dear Insured, After review, the carrier has denied coverage for th"},{"id":"D2","category":"Reduced Quantity / Scope","carrierPosition":"Carrier reduced quantities or omitted line items from the estimate.","contractorPosition":"Contractor''s measured scope reflects the actual quantities required.","supportingEvidence":"Detected in uploaded documents: \"…RESERVATION OF RIGHTS / PARTIAL DENIAL LETTER Dear Insured, After review, the carrier has denied coverag…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Restore reduced/omitted quantities to measured values.","sourceSnippet":"RESERVATION OF RIGHTS / PARTIAL DENIAL LETTER Dear Insured, After review, the carrier has denied coverag"},{"id":"D3","category":"Depreciation","carrierPosition":"Carrier applied depreciation reducing the recoverable amount.","contractorPosition":"Recoverable depreciation is owed upon completion of replacement.","supportingEvidence":"Detected in uploaded documents: \"…olicy. We have reduced the quantity of shingles and applied depreciation to arrive at actual cash value (ACV). Overhead and profit (O&P) is…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Release recoverable depreciation per the replacement-cost provision.","sourceSnippet":"olicy. We have reduced the quantity of shingles and applied depreciation to arrive at actual cash value (ACV). Overhead and profit (O&P) is"},{"id":"D4","category":"Matching","carrierPosition":"Carrier declined to pay for matching of adjacent materials.","contractorPosition":"Reasonable matching is required to restore pre-loss uniform appearance.","supportingEvidence":"Detected in uploaded documents: \"…ot warranted on this single-trade loss. We will not pay for matching of undamaged slopes. Flashing reuse is acceptable. Ridge ventilation wa…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include matching scope per applicable matching provision.","sourceSnippet":"ot warranted on this single-trade loss. We will not pay for matching of undamaged slopes. Flashing reuse is acceptable. Ridge ventilation wa"},{"id":"D5","category":"Overhead & Profit (O&P)","carrierPosition":"Carrier omitted or denied general contractor overhead and profit.","contractorPosition":"Project complexity and trade count warrant O&P.","supportingEvidence":"Detected in uploaded documents: \"…applied depreciation to arrive at actual cash value (ACV). Overhead and profit (O&P) is not warranted on this single-trade loss. We will no…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Add 10% overhead and 10% profit on the qualifying base.","sourceSnippet":"applied depreciation to arrive at actual cash value (ACV). Overhead and profit (O&P) is not warranted on this single-trade loss. We will no"},{"id":"D6","category":"Code / Permit","carrierPosition":"Carrier disputed code-upgrade or permit-related items.","contractorPosition":"Code-required upgrades and permits are mandatory for compliant restoration.","supportingEvidence":"Detected in uploaded documents: \"…cceptable. Ridge ventilation was omitted from the estimate. Permit and code upgrade costs are excluded. The unit pricing reflects prevailing…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include code-upgrade and permit costs (CITATION VERIFICATION REQUIRED).","sourceSnippet":"cceptable. Ridge ventilation was omitted from the estimate. Permit and code upgrade costs are excluded. The unit pricing reflects prevailing"},{"id":"D7","category":"Flashing","carrierPosition":"Carrier omitted or reduced flashing replacement.","contractorPosition":"Flashing must be replaced, not reused, during roof replacement.","supportingEvidence":"Detected in uploaded documents: \"…ade loss. We will not pay for matching of undamaged slopes. Flashing reuse is acceptable. Ridge ventilation was omitted from the estimate. P…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include replacement of step, counter, and apron flashing.","sourceSnippet":"ade loss. We will not pay for matching of undamaged slopes. Flashing reuse is acceptable. Ridge ventilation was omitted from the estimate. P"},{"id":"D8","category":"Ventilation","carrierPosition":"Carrier omitted or reduced ventilation components.","contractorPosition":"Ventilation components are required by code and manufacturer warranty.","supportingEvidence":"Detected in uploaded documents: \"…ng of undamaged slopes. Flashing reuse is acceptable. Ridge ventilation was omitted from the estimate. Permit and code upgrade costs are exc…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include ridge/intake ventilation per code & manufacturer (VERIFICATION REQUIRED).","sourceSnippet":"ng of undamaged slopes. Flashing reuse is acceptable. Ridge ventilation was omitted from the estimate. Permit and code upgrade costs are exc"},{"id":"D9","category":"Pricing","carrierPosition":"Carrier applied pricing below prevailing market rates.","contractorPosition":"Pricing should reflect current prevailing market unit costs.","supportingEvidence":"Detected in uploaded documents: \"…imate. Permit and code upgrade costs are excluded. The unit pricing reflects prevailing market rates. Tear-off labor and steep/two-story acc…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Correct unit pricing to current prevailing rates (VERIFICATION REQUIRED).","sourceSnippet":"imate. Permit and code upgrade costs are excluded. The unit pricing reflects prevailing market rates. Tear-off labor and steep/two-story acc"},{"id":"D10","category":"Labor / Access / Waste","carrierPosition":"Carrier reduced labor, access, waste, or detach/reset allowances.","contractorPosition":"Field conditions require the claimed labor, access, and waste factors.","supportingEvidence":"Detected in uploaded documents: \"…xcluded. The unit pricing reflects prevailing market rates. Tear-off labor and steep/two-story access charges have been reduced. Total carri…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Restore labor/access/waste/detach-reset to field-measured values.","sourceSnippet":"xcluded. The unit pricing reflects prevailing market rates. Tear-off labor and steep/two-story access charges have been reduced. Total carri"}]', '{"hasContractorEstimate":false,"lines":[{"item":"Line-by-line variance","carrierValue":"—","contractorValue":"—","variance":"—","note":"PLACEHOLDER: No contractor estimate uploaded. Upload a contractor/Xactimate estimate to generate a true line-by-line variance."}],"opBase":24500,"opOverhead":2450,"opProfit":2450,"note":"No contractor estimate uploaded — variance is a placeholder pending contractor documents."}', '{"passed":false,"checks":[{"key":"code_citation_exists","label":"Every code citation exists & is verified","passed":false,"detail":"Automated code citation verification is not enabled — no verified building-code database is connected. A licensed adjuster/contractor must verify all code citations manually."},{"key":"statute_exists","label":"Every statute exists & is verified","passed":false,"detail":"No verified statute database is connected. Statutory references must be manually verified."},{"key":"ordinance_exists","label":"Every ordinance exists & is verified","passed":false,"detail":"No verified ordinance database is connected. Local ordinances must be manually verified."},{"key":"manufacturer_req_exists","label":"Every manufacturer requirement exists & is verified","passed":false,"detail":"No verified manufacturer specification database is connected. Manufacturer requirements must be manually verified against published installation manuals."},{"key":"quantity_correct","label":"Every quantity calculation is correct","passed":true,"detail":"O&P math verified: overhead = base × 10%, profit = base × 10%, deductible applied once."},{"key":"line_item_supported","label":"Every line item is supported","passed":false,"detail":"Line items cannot be confirmed as supported without verified authority. Manual review required."},{"key":"no_unsupported_claim","label":"No unsupported claim exists","passed":false,"detail":"Disputes are present but lack verified supporting authority (code/manufacturer columns are blank). They are therefore currently unsupported pending verification."},{"key":"no_fabricated_authority","label":"No fabricated authority exists","passed":true,"detail":"PASS — the system did not fabricate any code, statute, ordinance, or manufacturer authority. All authority columns are intentionally blank pending manual verification."},{"key":"no_speculative_pricing","label":"No speculative pricing exists","passed":true,"detail":"PASS — no pricing was invented. Pricing fields are sourced from linked claim data or flagged ''VERIFICATION REQUIRED''."}],"blockingReason":"QC AUDIT FAILED — package blocked from export. Automated code/statute/ordinance/manufacturer verification is not yet enabled. Manual review by a licensed adjuster/contractor is required before sending to carrier."}') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_packages (id, claim_id, status, qc_passed, created_by, created_at, executive_summary, dispute_matrix_json, variance_report_json, qc_audit_json) VALUES ('d7549678-20fd-42d0-a7a2-2ff30bdfe141', NULL, 'complete', false, 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 1783849656, 'This Claim Defense package analyzes 2 uploaded document(s). 9 dispute area(s) were identified through deterministic keyword analysis: Coverage Denial, Reduced Quantity / Scope, Matching, Overhead & Profit (O&P), Code / Permit, Flashing, Ventilation, Pricing, Labor / Access / Waste. An O&P base of $70,761 was identified (overhead $7,076.1, profit $7,076.1). The QC audit FAILED: automated verification of code citations, statutes, ordinances, and manufacturer requirements is not enabled, so the package is blocked from export. A licensed adjuster/contractor must verify all supporting authority manually before this package may be sent to the carrier.', '[{"id":"D1","category":"Coverage Denial","carrierPosition":"Carrier denied or excluded coverage for the disputed scope.","contractorPosition":"Contractor asserts the loss/scope is covered and required for proper restoration.","supportingEvidence":"Detected in uploaded documents: \"…-08 Price List OKTU8X_APR26 MAXX SUPPLEMENT Approval-Ready. Denial-Resistant. Carrier Current RCV $40,559.87 Revised RCV Requested $52,929.3…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Reverse denial and include disputed scope in the estimate.","sourceSnippet":"-08 Price List OKTU8X_APR26 MAXX SUPPLEMENT Approval-Ready. Denial-Resistant. Carrier Current RCV $40,559.87 Revised RCV Requested $52,929.3"},{"id":"D2","category":"Reduced Quantity / Scope","carrierPosition":"Carrier reduced quantities or omitted line items from the estimate.","contractorPosition":"Contractor''s measured scope reflects the actual quantities required.","supportingEvidence":"Detected in uploaded documents: \"…e above-referenced claim. This packet identifies line items omitted, under-quantified, or under-priced in the original carrier scope. Every…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Restore reduced/omitted quantities to measured values.","sourceSnippet":"e above-referenced claim. This packet identifies line items omitted, under-quantified, or under-priced in the original carrier scope. Every"},{"id":"D3","category":"Matching","carrierPosition":"Carrier declined to pay for matching of adjacent materials.","contractorPosition":"Reasonable matching is required to restore pre-loss uniform appearance.","supportingEvidence":"Detected in uploaded documents: \"…exhaust per IRC R806.2 (replace mixed turtle/box vents with continuous ridge vent + matching soffit intake) IRC R806.2 requires balanced ven…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include matching scope per applicable matching provision.","sourceSnippet":"exhaust per IRC R806.2 (replace mixed turtle/box vents with continuous ridge vent + matching soffit intake) IRC R806.2 requires balanced ven"},{"id":"D4","category":"Overhead & Profit (O&P)","carrierPosition":"Carrier omitted or denied general contractor overhead and profit.","contractorPosition":"Project complexity and trade count warrant O&P.","supportingEvidence":"Detected in uploaded documents: \"…y applied by carrier — not re-applied in this supplement. • O&P strategy: reconcile_full — three-trade rule: 4 trade(s) detected (threshold…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Add 10% overhead and 10% profit on the qualifying base.","sourceSnippet":"y applied by carrier — not re-applied in this supplement. • O&P strategy: reconcile_full — three-trade rule: 4 trade(s) detected (threshold"},{"id":"D5","category":"Code / Permit","carrierPosition":"Carrier disputed code-upgrade or permit-related items.","contractorPosition":"Code-required upgrades and permits are mandatory for compliant restoration.","supportingEvidence":"Detected in uploaded documents: \"…ed by carrier-scope comparison, measurement reconciliation, code/manufacturer citations, and/or field photo evidence. Unsupported items are…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include code-upgrade and permit costs (CITATION VERIFICATION REQUIRED).","sourceSnippet":"ed by carrier-scope comparison, measurement reconciliation, code/manufacturer citations, and/or field photo evidence. Unsupported items are"},{"id":"D6","category":"Flashing","carrierPosition":"Carrier omitted or reduced flashing replacement.","contractorPosition":"Flashing must be replaced, not reused, during roof replacement.","supportingEvidence":"Detected in uploaded documents: \"…5, Ridge cap 70/30, Starter 80/20, Gutters 55/45, Pipe-jack flashing 60/40; tear-off, steep charge, D&R vents/satellite, and dumpsters scope…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include replacement of step, counter, and apron flashing.","sourceSnippet":"5, Ridge cap 70/30, Starter 80/20, Gutters 55/45, Pipe-jack flashing 60/40; tear-off, steep charge, D&R vents/satellite, and dumpsters scope"},{"id":"D7","category":"Ventilation","carrierPosition":"Carrier omitted or reduced ventilation components.","contractorPosition":"Ventilation components are required by code and manufacturer warranty.","supportingEvidence":"Detected in uploaded documents: \"…t. 1.00 EA $200.00 $17.03 $217.03 RFG-102 RFG RVENT — Ridge ventilation — balanced intake/exhaust per IRC R806.2 (replace mixed turtle/box v…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include ridge/intake ventilation per code & manufacturer (VERIFICATION REQUIRED).","sourceSnippet":"t. 1.00 EA $200.00 $17.03 $217.03 RFG-102 RFG RVENT — Ridge ventilation — balanced intake/exhaust per IRC R806.2 (replace mixed turtle/box v"},{"id":"D8","category":"Pricing","carrierPosition":"Carrier applied pricing below prevailing market rates.","contractorPosition":"Pricing should reflect current prevailing market unit costs.","supportingEvidence":"Detected in uploaded documents: \"…OK 74037 Date of Loss 2025-05-21 Date Inspected 2026-04-08 Price List OKTU8X_APR26 MAXX SUPPLEMENT Approval-Ready. Denial-Resistant. Carrie…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Correct unit pricing to current prevailing rates (VERIFICATION REQUIRED).","sourceSnippet":"OK 74037 Date of Loss 2025-05-21 Date Inspected 2026-04-08 Price List OKTU8X_APR26 MAXX SUPPLEMENT Approval-Ready. Denial-Resistant. Carrie"},{"id":"D9","category":"Labor / Access / Waste","carrierPosition":"Carrier reduced labor, access, waste, or detach/reset allowances.","contractorPosition":"Field conditions require the claimed labor, access, and waste factors.","supportingEvidence":"Detected in uploaded documents: \"…puted at Jenks/Tulsa combined 8.517% with per-line material/labor split [1.00 EA, $286.77]. Roofing (RFG) — 3 item(s): • OL-001 (RFG DRIP) —…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Restore labor/access/waste/detach-reset to field-measured values.","sourceSnippet":"puted at Jenks/Tulsa combined 8.517% with per-line material/labor split [1.00 EA, $286.77]. Roofing (RFG) — 3 item(s): • OL-001 (RFG DRIP) —"}]', '{"hasContractorEstimate":true,"lines":[{"item":"Line-by-line variance","carrierValue":"VERIFICATION REQUIRED","contractorValue":"VERIFICATION REQUIRED","variance":"—","note":"Automated line-item parsing is not enabled. A line-by-line comparison must be performed manually from the uploaded estimates."}],"opBase":70761,"opOverhead":7076.1,"opProfit":7076.1,"note":"Variance derived from linked claim data and uploaded documents. Line-item parsing requires manual confirmation."}', '{"passed":false,"checks":[{"key":"code_citation_exists","label":"Every code citation exists & is verified","passed":false,"detail":"Automated code citation verification is not enabled — no verified building-code database is connected. A licensed adjuster/contractor must verify all code citations manually."},{"key":"statute_exists","label":"Every statute exists & is verified","passed":false,"detail":"No verified statute database is connected. Statutory references must be manually verified."},{"key":"ordinance_exists","label":"Every ordinance exists & is verified","passed":false,"detail":"No verified ordinance database is connected. Local ordinances must be manually verified."},{"key":"manufacturer_req_exists","label":"Every manufacturer requirement exists & is verified","passed":false,"detail":"No verified manufacturer specification database is connected. Manufacturer requirements must be manually verified against published installation manuals."},{"key":"quantity_correct","label":"Every quantity calculation is correct","passed":true,"detail":"O&P math verified: overhead = base × 10%, profit = base × 10%, deductible applied once."},{"key":"line_item_supported","label":"Every line item is supported","passed":false,"detail":"Line items cannot be confirmed as supported without verified authority. Manual review required."},{"key":"no_unsupported_claim","label":"No unsupported claim exists","passed":false,"detail":"Disputes are present but lack verified supporting authority (code/manufacturer columns are blank). They are therefore currently unsupported pending verification."},{"key":"no_fabricated_authority","label":"No fabricated authority exists","passed":true,"detail":"PASS — the system did not fabricate any code, statute, ordinance, or manufacturer authority. All authority columns are intentionally blank pending manual verification."},{"key":"no_speculative_pricing","label":"No speculative pricing exists","passed":true,"detail":"PASS — no pricing was invented. Pricing fields are sourced from linked claim data or flagged ''VERIFICATION REQUIRED''."}],"blockingReason":"QC AUDIT FAILED — package blocked from export. Automated code/statute/ordinance/manufacturer verification is not yet enabled. Manual review by a licensed adjuster/contractor is required before sending to carrier."}') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_packages (id, claim_id, status, qc_passed, created_by, created_at, executive_summary, dispute_matrix_json, variance_report_json, qc_audit_json) VALUES ('bc5fcbd5-e674-4523-9d97-509bea219190', NULL, 'complete', false, 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 1783849928, 'This Claim Defense package analyzes 4 uploaded document(s). 9 dispute area(s) were identified through deterministic keyword analysis: Coverage Denial, Reduced Quantity / Scope, Matching, Overhead & Profit (O&P), Code / Permit, Flashing, Ventilation, Pricing, Labor / Access / Waste. An O&P base of $70,761 was identified (overhead $7,076.1, profit $7,076.1). The QC audit FAILED: automated verification of code citations, statutes, ordinances, and manufacturer requirements is not enabled, so the package is blocked from export. A licensed adjuster/contractor must verify all supporting authority manually before this package may be sent to the carrier.', '[{"id":"D1","category":"Coverage Denial","carrierPosition":"Carrier denied or excluded coverage for the disputed scope.","contractorPosition":"Contractor asserts the loss/scope is covered and required for proper restoration.","supportingEvidence":"Detected in uploaded documents: \"…-08 Price List OKTU8X_APR26 MAXX SUPPLEMENT Approval-Ready. Denial-Resistant. Carrier Current RCV $40,559.87 Revised RCV Requested $52,929.3…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Reverse denial and include disputed scope in the estimate.","sourceSnippet":"-08 Price List OKTU8X_APR26 MAXX SUPPLEMENT Approval-Ready. Denial-Resistant. Carrier Current RCV $40,559.87 Revised RCV Requested $52,929.3"},{"id":"D2","category":"Reduced Quantity / Scope","carrierPosition":"Carrier reduced quantities or omitted line items from the estimate.","contractorPosition":"Contractor''s measured scope reflects the actual quantities required.","supportingEvidence":"Detected in uploaded documents: \"…e above-referenced claim. This packet identifies line items omitted, under-quantified, or under-priced in the original carrier scope. Every…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Restore reduced/omitted quantities to measured values.","sourceSnippet":"e above-referenced claim. This packet identifies line items omitted, under-quantified, or under-priced in the original carrier scope. Every"},{"id":"D3","category":"Matching","carrierPosition":"Carrier declined to pay for matching of adjacent materials.","contractorPosition":"Reasonable matching is required to restore pre-loss uniform appearance.","supportingEvidence":"Detected in uploaded documents: \"…exhaust per IRC R806.2 (replace mixed turtle/box vents with continuous ridge vent + matching soffit intake) IRC R806.2 requires balanced ven…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include matching scope per applicable matching provision.","sourceSnippet":"exhaust per IRC R806.2 (replace mixed turtle/box vents with continuous ridge vent + matching soffit intake) IRC R806.2 requires balanced ven"},{"id":"D4","category":"Overhead & Profit (O&P)","carrierPosition":"Carrier omitted or denied general contractor overhead and profit.","contractorPosition":"Project complexity and trade count warrant O&P.","supportingEvidence":"Detected in uploaded documents: \"…y applied by carrier — not re-applied in this supplement. • O&P strategy: reconcile_full — three-trade rule: 4 trade(s) detected (threshold…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Add 10% overhead and 10% profit on the qualifying base.","sourceSnippet":"y applied by carrier — not re-applied in this supplement. • O&P strategy: reconcile_full — three-trade rule: 4 trade(s) detected (threshold"},{"id":"D5","category":"Code / Permit","carrierPosition":"Carrier disputed code-upgrade or permit-related items.","contractorPosition":"Code-required upgrades and permits are mandatory for compliant restoration.","supportingEvidence":"Detected in uploaded documents: \"…ed by carrier-scope comparison, measurement reconciliation, code/manufacturer citations, and/or field photo evidence. Unsupported items are…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include code-upgrade and permit costs (CITATION VERIFICATION REQUIRED).","sourceSnippet":"ed by carrier-scope comparison, measurement reconciliation, code/manufacturer citations, and/or field photo evidence. Unsupported items are"},{"id":"D6","category":"Flashing","carrierPosition":"Carrier omitted or reduced flashing replacement.","contractorPosition":"Flashing must be replaced, not reused, during roof replacement.","supportingEvidence":"Detected in uploaded documents: \"…5, Ridge cap 70/30, Starter 80/20, Gutters 55/45, Pipe-jack flashing 60/40; tear-off, steep charge, D&R vents/satellite, and dumpsters scope…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include replacement of step, counter, and apron flashing.","sourceSnippet":"5, Ridge cap 70/30, Starter 80/20, Gutters 55/45, Pipe-jack flashing 60/40; tear-off, steep charge, D&R vents/satellite, and dumpsters scope"},{"id":"D7","category":"Ventilation","carrierPosition":"Carrier omitted or reduced ventilation components.","contractorPosition":"Ventilation components are required by code and manufacturer warranty.","supportingEvidence":"Detected in uploaded documents: \"…t. 1.00 EA $200.00 $17.03 $217.03 RFG-102 RFG RVENT — Ridge ventilation — balanced intake/exhaust per IRC R806.2 (replace mixed turtle/box v…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include ridge/intake ventilation per code & manufacturer (VERIFICATION REQUIRED).","sourceSnippet":"t. 1.00 EA $200.00 $17.03 $217.03 RFG-102 RFG RVENT — Ridge ventilation — balanced intake/exhaust per IRC R806.2 (replace mixed turtle/box v"},{"id":"D8","category":"Pricing","carrierPosition":"Carrier applied pricing below prevailing market rates.","contractorPosition":"Pricing should reflect current prevailing market unit costs.","supportingEvidence":"Detected in uploaded documents: \"…OK 74037 Date of Loss 2025-05-21 Date Inspected 2026-04-08 Price List OKTU8X_APR26 MAXX SUPPLEMENT Approval-Ready. Denial-Resistant. Carrie…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Correct unit pricing to current prevailing rates (VERIFICATION REQUIRED).","sourceSnippet":"OK 74037 Date of Loss 2025-05-21 Date Inspected 2026-04-08 Price List OKTU8X_APR26 MAXX SUPPLEMENT Approval-Ready. Denial-Resistant. Carrie"},{"id":"D9","category":"Labor / Access / Waste","carrierPosition":"Carrier reduced labor, access, waste, or detach/reset allowances.","contractorPosition":"Field conditions require the claimed labor, access, and waste factors.","supportingEvidence":"Detected in uploaded documents: \"…puted at Jenks/Tulsa combined 8.517% with per-line material/labor split [1.00 EA, $286.77]. Roofing (RFG) — 3 item(s): • OL-001 (RFG DRIP) —…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Restore labor/access/waste/detach-reset to field-measured values.","sourceSnippet":"puted at Jenks/Tulsa combined 8.517% with per-line material/labor split [1.00 EA, $286.77]. Roofing (RFG) — 3 item(s): • OL-001 (RFG DRIP) —"}]', '{"hasContractorEstimate":true,"lines":[{"item":"Line-by-line variance","carrierValue":"VERIFICATION REQUIRED","contractorValue":"VERIFICATION REQUIRED","variance":"—","note":"Automated line-item parsing is not enabled. A line-by-line comparison must be performed manually from the uploaded estimates."}],"opBase":70761,"opOverhead":7076.1,"opProfit":7076.1,"note":"Variance derived from linked claim data and uploaded documents. Line-item parsing requires manual confirmation."}', '{"passed":false,"checks":[{"key":"code_citation_exists","label":"Every code citation exists & is verified","passed":false,"detail":"Automated code citation verification is not enabled — no verified building-code database is connected. A licensed adjuster/contractor must verify all code citations manually."},{"key":"statute_exists","label":"Every statute exists & is verified","passed":false,"detail":"No verified statute database is connected. Statutory references must be manually verified."},{"key":"ordinance_exists","label":"Every ordinance exists & is verified","passed":false,"detail":"No verified ordinance database is connected. Local ordinances must be manually verified."},{"key":"manufacturer_req_exists","label":"Every manufacturer requirement exists & is verified","passed":false,"detail":"No verified manufacturer specification database is connected. Manufacturer requirements must be manually verified against published installation manuals."},{"key":"quantity_correct","label":"Every quantity calculation is correct","passed":true,"detail":"O&P math verified: overhead = base × 10%, profit = base × 10%, deductible applied once."},{"key":"line_item_supported","label":"Every line item is supported","passed":false,"detail":"Line items cannot be confirmed as supported without verified authority. Manual review required."},{"key":"no_unsupported_claim","label":"No unsupported claim exists","passed":false,"detail":"Disputes are present but lack verified supporting authority (code/manufacturer columns are blank). They are therefore currently unsupported pending verification."},{"key":"no_fabricated_authority","label":"No fabricated authority exists","passed":true,"detail":"PASS — the system did not fabricate any code, statute, ordinance, or manufacturer authority. All authority columns are intentionally blank pending manual verification."},{"key":"no_speculative_pricing","label":"No speculative pricing exists","passed":true,"detail":"PASS — no pricing was invented. Pricing fields are sourced from linked claim data or flagged ''VERIFICATION REQUIRED''."}],"blockingReason":"QC AUDIT FAILED — package blocked from export. Automated code/statute/ordinance/manufacturer verification is not yet enabled. Manual review by a licensed adjuster/contractor is required before sending to carrier."}') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_packages (id, claim_id, status, qc_passed, created_by, created_at, executive_summary, dispute_matrix_json, variance_report_json, qc_audit_json) VALUES ('16cf4c6f-aa29-485d-8cbf-5d57b285f5d2', NULL, 'complete', false, 'fac837a9-5f5d-4e93-8cb7-b6f3cc062c37', 1783850046, 'This Claim Defense package analyzes 2 uploaded document(s). 9 dispute area(s) were identified through deterministic keyword analysis: Coverage Denial, Reduced Quantity / Scope, Matching, Overhead & Profit (O&P), Code / Permit, Flashing, Ventilation, Pricing, Labor / Access / Waste. An O&P base of $70,761 was identified (overhead $7,076.1, profit $7,076.1). The QC audit FAILED: automated verification of code citations, statutes, ordinances, and manufacturer requirements is not enabled, so the package is blocked from export. A licensed adjuster/contractor must verify all supporting authority manually before this package may be sent to the carrier.', '[{"id":"D1","category":"Coverage Denial","carrierPosition":"Carrier denied or excluded coverage for the disputed scope.","contractorPosition":"Contractor asserts the loss/scope is covered and required for proper restoration.","supportingEvidence":"Detected in uploaded documents: \"…-08 Price List OKTU8X_APR26 MAXX SUPPLEMENT Approval-Ready. Denial-Resistant. Carrier Current RCV $40,559.87 Revised RCV Requested $52,929.3…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Reverse denial and include disputed scope in the estimate.","sourceSnippet":"-08 Price List OKTU8X_APR26 MAXX SUPPLEMENT Approval-Ready. Denial-Resistant. Carrier Current RCV $40,559.87 Revised RCV Requested $52,929.3"},{"id":"D2","category":"Reduced Quantity / Scope","carrierPosition":"Carrier reduced quantities or omitted line items from the estimate.","contractorPosition":"Contractor''s measured scope reflects the actual quantities required.","supportingEvidence":"Detected in uploaded documents: \"…e above-referenced claim. This packet identifies line items omitted, under-quantified, or under-priced in the original carrier scope. Every…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Restore reduced/omitted quantities to measured values.","sourceSnippet":"e above-referenced claim. This packet identifies line items omitted, under-quantified, or under-priced in the original carrier scope. Every"},{"id":"D3","category":"Matching","carrierPosition":"Carrier declined to pay for matching of adjacent materials.","contractorPosition":"Reasonable matching is required to restore pre-loss uniform appearance.","supportingEvidence":"Detected in uploaded documents: \"…exhaust per IRC R806.2 (replace mixed turtle/box vents with continuous ridge vent + matching soffit intake) IRC R806.2 requires balanced ven…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include matching scope per applicable matching provision.","sourceSnippet":"exhaust per IRC R806.2 (replace mixed turtle/box vents with continuous ridge vent + matching soffit intake) IRC R806.2 requires balanced ven"},{"id":"D4","category":"Overhead & Profit (O&P)","carrierPosition":"Carrier omitted or denied general contractor overhead and profit.","contractorPosition":"Project complexity and trade count warrant O&P.","supportingEvidence":"Detected in uploaded documents: \"…y applied by carrier — not re-applied in this supplement. • O&P strategy: reconcile_full — three-trade rule: 4 trade(s) detected (threshold…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Add 10% overhead and 10% profit on the qualifying base.","sourceSnippet":"y applied by carrier — not re-applied in this supplement. • O&P strategy: reconcile_full — three-trade rule: 4 trade(s) detected (threshold"},{"id":"D5","category":"Code / Permit","carrierPosition":"Carrier disputed code-upgrade or permit-related items.","contractorPosition":"Code-required upgrades and permits are mandatory for compliant restoration.","supportingEvidence":"Detected in uploaded documents: \"…ed by carrier-scope comparison, measurement reconciliation, code/manufacturer citations, and/or field photo evidence. Unsupported items are…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include code-upgrade and permit costs (CITATION VERIFICATION REQUIRED).","sourceSnippet":"ed by carrier-scope comparison, measurement reconciliation, code/manufacturer citations, and/or field photo evidence. Unsupported items are"},{"id":"D6","category":"Flashing","carrierPosition":"Carrier omitted or reduced flashing replacement.","contractorPosition":"Flashing must be replaced, not reused, during roof replacement.","supportingEvidence":"Detected in uploaded documents: \"…5, Ridge cap 70/30, Starter 80/20, Gutters 55/45, Pipe-jack flashing 60/40; tear-off, steep charge, D&R vents/satellite, and dumpsters scope…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include replacement of step, counter, and apron flashing.","sourceSnippet":"5, Ridge cap 70/30, Starter 80/20, Gutters 55/45, Pipe-jack flashing 60/40; tear-off, steep charge, D&R vents/satellite, and dumpsters scope"},{"id":"D7","category":"Ventilation","carrierPosition":"Carrier omitted or reduced ventilation components.","contractorPosition":"Ventilation components are required by code and manufacturer warranty.","supportingEvidence":"Detected in uploaded documents: \"…t. 1.00 EA $200.00 $17.03 $217.03 RFG-102 RFG RVENT — Ridge ventilation — balanced intake/exhaust per IRC R806.2 (replace mixed turtle/box v…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Include ridge/intake ventilation per code & manufacturer (VERIFICATION REQUIRED).","sourceSnippet":"t. 1.00 EA $200.00 $17.03 $217.03 RFG-102 RFG RVENT — Ridge ventilation — balanced intake/exhaust per IRC R806.2 (replace mixed turtle/box v"},{"id":"D8","category":"Pricing","carrierPosition":"Carrier applied pricing below prevailing market rates.","contractorPosition":"Pricing should reflect current prevailing market unit costs.","supportingEvidence":"Detected in uploaded documents: \"…OK 74037 Date of Loss 2025-05-21 Date Inspected 2026-04-08 Price List OKTU8X_APR26 MAXX SUPPLEMENT Approval-Ready. Denial-Resistant. Carrie…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Correct unit pricing to current prevailing rates (VERIFICATION REQUIRED).","sourceSnippet":"OK 74037 Date of Loss 2025-05-21 Date Inspected 2026-04-08 Price List OKTU8X_APR26 MAXX SUPPLEMENT Approval-Ready. Denial-Resistant. Carrie"},{"id":"D9","category":"Labor / Access / Waste","carrierPosition":"Carrier reduced labor, access, waste, or detach/reset allowances.","contractorPosition":"Field conditions require the claimed labor, access, and waste factors.","supportingEvidence":"Detected in uploaded documents: \"…puted at Jenks/Tulsa combined 8.517% with per-line material/labor split [1.00 EA, $286.77]. Roofing (RFG) — 3 item(s): • OL-001 (RFG DRIP) —…\"","applicableCode":"","manufacturerReq":"","requestedRevision":"Restore labor/access/waste/detach-reset to field-measured values.","sourceSnippet":"puted at Jenks/Tulsa combined 8.517% with per-line material/labor split [1.00 EA, $286.77]. Roofing (RFG) — 3 item(s): • OL-001 (RFG DRIP) —"}]', '{"hasContractorEstimate":true,"lines":[{"item":"Line-by-line variance","carrierValue":"VERIFICATION REQUIRED","contractorValue":"VERIFICATION REQUIRED","variance":"—","note":"Automated line-item parsing is not enabled. A line-by-line comparison must be performed manually from the uploaded estimates."}],"opBase":70761,"opOverhead":7076.1,"opProfit":7076.1,"note":"Variance derived from linked claim data and uploaded documents. Line-item parsing requires manual confirmation."}', '{"passed":false,"checks":[{"key":"code_citation_exists","label":"Every code citation exists & is verified","passed":false,"detail":"Automated code citation verification is not enabled — no verified building-code database is connected. A licensed adjuster/contractor must verify all code citations manually."},{"key":"statute_exists","label":"Every statute exists & is verified","passed":false,"detail":"No verified statute database is connected. Statutory references must be manually verified."},{"key":"ordinance_exists","label":"Every ordinance exists & is verified","passed":false,"detail":"No verified ordinance database is connected. Local ordinances must be manually verified."},{"key":"manufacturer_req_exists","label":"Every manufacturer requirement exists & is verified","passed":false,"detail":"No verified manufacturer specification database is connected. Manufacturer requirements must be manually verified against published installation manuals."},{"key":"quantity_correct","label":"Every quantity calculation is correct","passed":true,"detail":"O&P math verified: overhead = base × 10%, profit = base × 10%, deductible applied once."},{"key":"line_item_supported","label":"Every line item is supported","passed":false,"detail":"Line items cannot be confirmed as supported without verified authority. Manual review required."},{"key":"no_unsupported_claim","label":"No unsupported claim exists","passed":false,"detail":"Disputes are present but lack verified supporting authority (code/manufacturer columns are blank). They are therefore currently unsupported pending verification."},{"key":"no_fabricated_authority","label":"No fabricated authority exists","passed":true,"detail":"PASS — the system did not fabricate any code, statute, ordinance, or manufacturer authority. All authority columns are intentionally blank pending manual verification."},{"key":"no_speculative_pricing","label":"No speculative pricing exists","passed":true,"detail":"PASS — no pricing was invented. Pricing fields are sourced from linked claim data or flagged ''VERIFICATION REQUIRED''."}],"blockingReason":"QC AUDIT FAILED — package blocked from export. Automated code/statute/ordinance/manufacturer verification is not yet enabled. Manual review by a licensed adjuster/contractor is required before sending to carrier."}') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_documents (id, package_id, kind, filename, original_name, mime_type, file_path, ocr_text, side, uploaded_at, storage_path) VALUES ('99c3166e-df1e-47d2-8d6a-0720c81b19ff', 'fce8808d-3ac2-45ef-98eb-4fb4535426e8', 'denial_letter', 'c79e14ec-8b44-4269-a4b8-3b70d8df0af8.pdf', 'SIE_LAU_SUPPLEMENT.pdf', 'application/pdf', 'fce8808d-3ac2-45ef-98eb-4fb4535426e8/99c3166e-df1e-47d2-8d6a-0720c81b19ff-c79e14ec-8b44-4269-a4b8-3b70d8df0af8.pdf', '', 'carrier', 1781044003, 'fce8808d-3ac2-45ef-98eb-4fb4535426e8/99c3166e-df1e-47d2-8d6a-0720c81b19ff-c79e14ec-8b44-4269-a4b8-3b70d8df0af8.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_documents (id, package_id, kind, filename, original_name, mime_type, file_path, ocr_text, side, uploaded_at, storage_path) VALUES ('c5697bc6-e3ce-4a01-a3e3-5f84ab5fc448', 'd090c119-e99f-495f-973f-ec46192b6d6a', 'partial_denial', 'e7a10fa7-472f-4368-9666-fe975da8a185.pdf', 'denial_letter.pdf', 'application/pdf', 'd090c119-e99f-495f-973f-ec46192b6d6a/c5697bc6-e3ce-4a01-a3e3-5f84ab5fc448-e7a10fa7-472f-4368-9666-fe975da8a185.pdf', '', 'carrier', 1781044105, 'd090c119-e99f-495f-973f-ec46192b6d6a/c5697bc6-e3ce-4a01-a3e3-5f84ab5fc448-e7a10fa7-472f-4368-9666-fe975da8a185.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_documents (id, package_id, kind, filename, original_name, mime_type, file_path, ocr_text, side, uploaded_at, storage_path) VALUES ('d9e607d8-96ae-40b4-9e71-681198c53c94', 'e6b83250-878c-4659-b566-5c4d7a0d0a09', 'denial_letter', 'afc84aaf-824e-4912-812b-9859d94325db.pdf', 'denial_letter.pdf', 'application/pdf', 'e6b83250-878c-4659-b566-5c4d7a0d0a09/d9e607d8-96ae-40b4-9e71-681198c53c94-afc84aaf-824e-4912-812b-9859d94325db.pdf', 'RESERVATION OF RIGHTS / PARTIAL DENIAL LETTER
Dear Insured,
After review, the carrier has denied coverage for the following items which are not
covered under the policy. We have reduced the quantity of shingles and applied
depreciation to arrive at actual cash value (ACV). Overhead and profit (O&P) is not
warranted on this single-trade loss.
We will not pay for matching of undamaged slopes. Flashing reuse is acceptable. Ridge
ventilation was omitted from the estimate. Permit and code upgrade costs are excluded.
The unit pricing reflects prevailing market rates. Tear-off labor and steep/two-story
access charges have been reduced.
Total carrier RCV: $24,500.00. Deductible: $2,500.00.
Sincerely, Desk Adjuster

-- 1 of 1 --

', 'carrier', 1781044340, 'e6b83250-878c-4659-b566-5c4d7a0d0a09/d9e607d8-96ae-40b4-9e71-681198c53c94-afc84aaf-824e-4912-812b-9859d94325db.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_documents (id, package_id, kind, filename, original_name, mime_type, file_path, ocr_text, side, uploaded_at, storage_path) VALUES ('5918ba36-96be-4780-8808-4b0b2466929a', 'e219a6ae-aca8-4490-a36a-d1e9b1df616b', 'denial_letter', '30930d50-7b4d-4824-b33d-b8d5b76deba6.pdf', 'denial_letter.pdf', 'application/pdf', 'e219a6ae-aca8-4490-a36a-d1e9b1df616b/5918ba36-96be-4780-8808-4b0b2466929a-30930d50-7b4d-4824-b33d-b8d5b76deba6.pdf', 'RESERVATION OF RIGHTS / PARTIAL DENIAL LETTER
Dear Insured,
After review, the carrier has denied coverage for the following items which are not
covered under the policy. We have reduced the quantity of shingles and applied
depreciation to arrive at actual cash value (ACV). Overhead and profit (O&P) is not
warranted on this single-trade loss.
We will not pay for matching of undamaged slopes. Flashing reuse is acceptable. Ridge
ventilation was omitted from the estimate. Permit and code upgrade costs are excluded.
The unit pricing reflects prevailing market rates. Tear-off labor and steep/two-story
access charges have been reduced.
Total carrier RCV: $24,500.00. Deductible: $2,500.00.
Sincerely, Desk Adjuster

-- 1 of 1 --

', 'carrier', 1781044572, 'e219a6ae-aca8-4490-a36a-d1e9b1df616b/5918ba36-96be-4780-8808-4b0b2466929a-30930d50-7b4d-4824-b33d-b8d5b76deba6.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_documents (id, package_id, kind, filename, original_name, mime_type, file_path, ocr_text, side, uploaded_at, storage_path) VALUES ('7ef01a20-af1a-4fb1-9484-7b2e49335c44', 'f66ba494-ea43-42d9-a0eb-07fcdcdba950', 'denial_letter', 'f6b9b458-11da-4909-8818-5054bd32092a.pdf', 'denial_letter.pdf', 'application/pdf', 'f66ba494-ea43-42d9-a0eb-07fcdcdba950/7ef01a20-af1a-4fb1-9484-7b2e49335c44-f6b9b458-11da-4909-8818-5054bd32092a.pdf', 'RESERVATION OF RIGHTS / PARTIAL DENIAL LETTER
Dear Insured,
After review, the carrier has denied coverage for the following items which are not
covered under the policy. We have reduced the quantity of shingles and applied
depreciation to arrive at actual cash value (ACV). Overhead and profit (O&P) is not
warranted on this single-trade loss.
We will not pay for matching of undamaged slopes. Flashing reuse is acceptable. Ridge
ventilation was omitted from the estimate. Permit and code upgrade costs are excluded.
The unit pricing reflects prevailing market rates. Tear-off labor and steep/two-story
access charges have been reduced.
Total carrier RCV: $24,500.00. Deductible: $2,500.00.
Sincerely, Desk Adjuster

-- 1 of 1 --

', 'carrier', 1781044687, 'f66ba494-ea43-42d9-a0eb-07fcdcdba950/7ef01a20-af1a-4fb1-9484-7b2e49335c44-f6b9b458-11da-4909-8818-5054bd32092a.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_documents (id, package_id, kind, filename, original_name, mime_type, file_path, ocr_text, side, uploaded_at, storage_path) VALUES ('70e3bcb0-bad4-40e9-8adb-aaed7a952945', 'd7549678-20fd-42d0-a7a2-2ff30bdfe141', 'denial_letter', 'e1a83c92-72c0-4a4a-951e-0505949b0741.pdf', 'SIE_LAU_SUPPLEMENT.pdf', 'application/pdf', 'd7549678-20fd-42d0-a7a2-2ff30bdfe141/70e3bcb0-bad4-40e9-8adb-aaed7a952945-e1a83c92-72c0-4a4a-951e-0505949b0741.pdf', 'Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 1 of 18
Carrier Country Financial
Claim # 600-1327756
Estimate # SIE_LAU4
Insured Sie Lau
Property 308 E 111th St S, Jenks, OK 74037
Date of Loss 2025-05-21
Date Inspected 2026-04-08
Price List OKTU8X_APR26
MAXX SUPPLEMENT
Approval-Ready. Denial-Resistant.
Carrier Current RCV
$40,559.87
Revised RCV Requested
$52,929.35
Additional RCV Requested
$12,369.48
• Deductible of $7,076.00 previously applied by carrier — not re-applied in this supplement.
• O&P strategy: reconcile_full — three-trade rule: 4 trade(s) detected (threshold ≥3 for GC O&P per PDF 05).
This MAXX SUPPLEMENT is submitted for review and approval. All requested line items are supported by carrier-scope
comparison, measurement reconciliation, code/manufacturer citations, and/or field photo evidence. Unsupported items are
excluded from the payable total and listed in the conditional / photo-needed appendix.

-- 1 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 2 of 18
Cover Letter 2026-06-03
RE Supplement to Claim 600-1327756
Insured Sie Lau
Property 308 E 111th St S, Jenks, OK 74037
Date of Loss 2025-05-21
To the adjuster of record at Country Financial:
Please find attached the MAXX SUPPLEMENT for the above-referenced claim. This packet identifies line items omitted,
under-quantified, or under-priced in the original carrier scope. Every item included in the payable total is supported by at least
one of: carrier-scope comparison, measurement reconciliation, code or manufacturer citation, or field photograph. Items
lacking adequate documentation at the time of submission are listed separately in the Conditional / Photo Needed section and
are NOT included in the requested totals.
Summary of totals:
Carrier Current RCV: $40,559.87
Direct Supplement RCV: $3,547.92
O&P Reconciliation: $8,821.56 (strategy: reconcile_full)
Additional RCV Requested: $12,369.48
Revised RCV Requested: $52,929.35
This supplement adds 4 supported line item(s):
General / Site (GEN) — 1 item(s):
• TAX-001 (TAX RECON) — Sales tax reconciliation — material tax recomputed at Jenks/Tulsa combined 8.517% with per-line
material/labor split [1.00 EA, $286.77].
Roofing (RFG) — 3 item(s):
• OL-001 (RFG DRIP) — Drip edge at eaves and rakes — recover into Coverage B (carrier struck through; required by current code)
[663.03 LF, $1,841.92].
• OL-003 (RFG SHTHRN) — Re-nail roof deck to current AHJ fastening pattern (4/6-nail high-wind) [65.92 SQ, $858.41].
• RFG-101 (RFG PIPELD) — Pipe jack / lead boot — REPLACE (not D&R) — 3-flange lead jack, manufacturer-spec (OKTU8X_APR26
item RFG_PJKL) [10.00 EA, $560.82].
This packet is submitted for review and approval. It does not waive any policy term, sublimit, deductible, or coverage decision.
Approval, partial approval, denial, or request for re-inspection remains with the carrier and adjuster of record. We remain
available to provide additional documentation, answer questions, or schedule a re-inspection at the property.

-- 2 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 3 of 18
Respectfully submitted,
Maxx Roofing & Construction LLC
Approval-Ready. Denial-Resistant.
maxxroofing.com

-- 3 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 4 of 18
Supplement Line Item Detail
A. Included in Payable Supplement Total
# Description Qty Unit Unit Price Tax RCV
OL-001 RFG DRIP — Drip edge at eaves and rakes —
recover into Coverage B (carrier struck through;
required by current code)
IRC R905.2.8.5 (Oklahoma adoption) requires drip edge at
eaves and rake edges of asphalt shingle roofs. Measured
perimeter = 663.03 LF. Carrier acknowledged this line and
struck it through into the Coverage B (code-upgrade) pool
— payable when incurred. Coverage D aggregate limit is
$70,761 with ~$54,304 of headroom available after the
carrier''s current Code Upgrade load.
663.03 LF $2.56 $144.56 $1,841.92
OL-003 RFG SHTHRN — Re-nail roof deck to current AHJ
fastening pattern (4/6-nail high-wind)
IRC R905.2.5 — where roof covering is removed down to
deck, existing deck fasteners must meet current code.
Jenks/Tulsa Co. AHJ commonly requires re-nail to 4- or
6-nail high-wind pattern as a condition of issuing the
re-roof permit. Re-nail labor is separate from new shingle
install and not bundled. Quantity = full roof area 65.92 SQ.
Code-upgrade item payable under Coverage B against the
Ordinance/Law endorsement.
65.92 SQ $12.00 $67.37 $858.41
TAX-001 TAX RECON — Sales tax reconciliation — material
tax recomputed at Jenks/Tulsa combined 8.517%
with per-line material/labor split
Oklahoma sales-tax treatment: MATERIALS are taxable at
the full Jenks combined rate (OK state 4.5% + Tulsa
County 0.367% + Jenks city 3.65% = 8.517%); LABOR,
demolition/tear-off, steep-charge labor, detach-&-reset
labor, and equipment (dumpsters / haul-off) are NOT
taxable. Carrier line base = $39,256.45 with $1,303.42
material tax applied. Per-line material/labor split applied to
the carrier scope — Shingle 60/40, Underlayment 70/30,
Ice & Water 75/25, Drip edge 65/35, Ridge cap 70/30,
Starter 80/20, Gutters 55/45, Pipe-jack flashing 60/40;
tear-off, steep charge, D&R vents/satellite, and dumpsters
scoped at 0% material — yields a taxable material base of
$18,670.72. Correct material tax at 8.517% = $1,590.19.
Carrier applied $1,303.42. Supplement the locked delta of
$286.77. (This line carries its dollar value directly as RCV;
sales tax is not layered on top of a tax line.)
1.00 EA $286.77 $0.00 $286.77

-- 4 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 5 of 18
# Description Qty Unit Unit Price Tax RCV
RFG-101 RFG PIPELD — Pipe jack / lead boot — REPLACE
(not D&R) — 3-flange lead jack, manufacturer-spec
(OKTU8X_APR26 item RFG_PJKL)
Carrier paid ''Flashing - pipe jack'' at $46.82 EA (10 EA =
$468.20) — that selector covers a generic plastic-collar
pipe-boot R&R. GAF Pro-Field Guide for Steep-Slope
Roofing and manufacturer install instructions require
REPLACEMENT (not detach & reset) when re-roofing: the
EPDM collar bonded to the field shingle cannot be reused
once the shingles below it are removed. A 3-flange lead
jack is the defensible spec for service life and warranty
compliance. OKTU8X_APR26 (April 2026 Tulsa pricing
area), item RFG_PJKL, lead-jack midpoint = $98.50 EA →
10 EA = $985.00. Net material-upgrade delta = $985.00 −
$468.20 = $516.80, plus sales tax on the material delta @
8.517% = $44.02. Locked line RCV = $560.82.
10.00 EA $56.08 $44.02 $560.82
B. Conditional / Pending Documentation
# Description Qty Unit Unit Price Tax RCV
OL-002 RFG SHTHCD — Sheathing 1/2" CDX — recover
into Coverage B (payable when incurred;
conditional on tear-off decking inspection)
IRC R803.1 / R905.2.1 — minimum nailable substrate is
7/16" OSB or 1/2" CDX with gaps ≤ 1/8". Carrier struck this
item through into Coverage B (payable when incurred).
Quantity = full roof area; payable for the SF where
post-tear-off inspection documents non-conforming
decking (gaps, rot, delamination, fastener-holding failure).
PHOTO NEEDED FOR decking gap ≥ 1/8" with tape
measurement AND any rotted/delaminated panels.
6,591.82 SF $2.15 $1,207.06 $15,379.47
GEN-101 GEN PERMIT — Building permit — Jenks / Tulsa
County roof re-roof permit
City of Jenks / Tulsa County permit is required for a
complete tear-off and re-roof on a residential property.
Typical permit fee ranges from $100 to $300 depending on
valuation. Final figure pending AHJ fee schedule
confirmation. PHOTO NEEDED FOR permit application /
receipt.
1.00 EA $200.00 $17.03 $217.03
RFG-102 RFG RVENT — Ridge ventilation — balanced
intake/exhaust per IRC R806.2 (replace mixed
turtle/box vents with continuous ridge vent +
matching soffit intake)
IRC R806.2 requires balanced ventilation with 40-50% of
NFA at the upper portion (within 3 ft of ridge). Carrier
scope re-sets existing turtle vents (6 EA) + box vents (4
EA) without addressing balance. Mixed exhaust
short-circuits airflow. Measured ridge = 214.22 LF
available for a continuous ridge vent system. Quantity
pending attic NFA calculation worksheet. PHOTO
NEEDED FOR attic-ventilation NFA calculation and
existing soffit intake measurement.
214.22 LF $8.50 $155.08 $1,975.95

-- 5 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 6 of 18
# Description Qty Unit Unit Price Tax RCV
RFG-103 RFG TARP — Emergency tarp / temporary repair at
DOL
DOL 5/21/2025 — if the insured incurred emergency tarp
or temporary-repair cost between DOL and adjuster
inspection, the cost is payable as mitigation under the
policy''s duties-after-loss clause. PHOTO NEEDED FOR
DOL-date temporary tarp invoice / receipt.
0.00 HR $0.00 $0.00 $0.00
PNT-101 PNT FAS — Paint fascia / color-match where drip
edge installs
Where new drip edge is installed at eaves and rakes,
painted fascia is disturbed and requires touch-up or full-run
paint to match. Quantity pending tear-off photos showing
fascia condition. PHOTO NEEDED FOR existing fascia
condition at eaves and rakes.
0.00 LF $0.00 $0.00 $0.00
RFG-104 RFG TS — Hail-strike test-square density evidence
(per slope)
Hail-strike density photos with 10x10 test squares per
slope establish the extent of impact damage and support
full-replacement scope. PHOTO NEEDED FOR hail-strike
density per slope (test square photos on each elevation).
0.00 EA $0.00 $0.00 $0.00
RFG-105 RFG SHGSTP — Steep charge true-up —
additional area at 10/12+ pitch (+8.71 SQ)
Carrier applied the 10/12-12/12 steep charge to 57.21 SQ;
total roof area is 65.92 SQ. If the EagleView pitch diagram
shows the full roof at 10/12+, supplement the delta of 8.71
SQ at the same unit price. PHOTO NEEDED FOR
EagleView pitch diagram confirming the steep area.
8.71 SQ $60.01 $44.52 $567.21
GTR-101 GTR VERIFY — Gutter system verification + color
match — confirm style/material/finish on each
elevation
Carrier scoped two gutter systems — 5" aluminum K-style
(294.30 LF) and 6" half-round aluminum (179.67 LF).
Confirm the existing profile, material, and finish on every
elevation so the replacement matches
like-kind-and-quality. PHOTO NEEDED FOR confirmation
of existing gutter style/color/material on each elevation —
overview photo of each gutter run with measurement tape
showing profile and confirmed material (aluminum vs steel
vs copper) and finish (mill / painted / Kynar).
0.00 EA $0.00 $0.00 $0.00
GTR-102 GTR COLOR — Aluminum color match upcharge
— 5% to 10% premium for non-stock color
Where the existing gutter finish is a non-stock /
special-order color, aluminum coil and downspout carry a
5%–10% premium over stock-color pricing. Quantity =
combined gutter run; price pending special-order
confirmation. PRICE PENDING — verify against current
ABC Supply / Beacon special-order pricing. PHOTO
NEEDED FOR existing gutter color sample / paint chip.
0.00 LF $0.00 $0.00 $0.00
GTR-001 GTR D&R — Gutter detach & reset (or R&R) at
eaves where damaged or required for roofing tie-in
Pending elevation photos and LF measurement.
0.00 LF $0.00 $0.00 $0.00

-- 6 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 7 of 18
# Description Qty Unit Unit Price Tax RCV
INT-001 DRY 1/2 — Interior drywall / paint / texture — repair
where storm-related leak occurred
Conditional pending interior moisture documentation,
photos, and room measurements.
0.00 SF $0.00 $0.00 $0.00
GEN-002 GEN ENVCTL — Environmental controls —
zip-wall dust barrier / negative air / air scrubber
Required when interior repairs follow roof leak or tear-off
debris exposure. Verify scope of interior work before
quantifying days.
0.00 DAY $0.00 $0.00 $0.00
GEN-003 FCP MASK — Floor / surface protection — RAM
board or plastic in work areas
Required to protect undamaged finished surfaces during
interior repairs and material movement. Quantify by SF of
protected path/area.
0.00 SF $0.00 $0.00 $0.00
GEN-004 GEN DR — Detach & reset non-damaged fixtures
(toilets, sinks, light fixtures, outlet covers, cabinets)
Non-damaged fixtures must be detached and reset to
access damaged surfaces. Quantify each fixture present in
affected rooms.
0.00 EA $0.00 $0.00 $0.00
GEN-005 GEN PROJM — Project supervision / job-related
overhead (site management, monitoring logs)
Job-related overhead per Xactimate guidance — separate
line items for project managers and on-site supervision.
Not included in GC O&P markup or unit prices.
0.00 DAY $0.00 $0.00 $0.00
DMO-002 DMO DUMPF — Dump fees / disposal — not
bundled into removal line items
Verify carrier scope explicitly excludes dump/disposal fees.
Apply local landfill rates for 65.92 SQ of tear-off +
code-driven add-ons.
0.00 EA $0.00 $0.00 $0.00
FRM-001 FRM HURCL — Hurricane / wind clip installation at
rafter-to-top-plate
Conditional — verify AHJ amendment requires hurricane
clips when reroofing or when more than 50% of roof
framing is exposed.
0.00 EA $0.00 $0.00 $0.00
RFG-013 RFG ENHF — Enhanced fastening — 6-nail pattern
per IRC R905.2.6 (+65.92 SQ)
IRC R905.2.6 / Table R905.2.6.1 mandates 6 fasteners
per shingle in basic wind zones ≥110 mph (3-sec gust) and
on roofs with >4:12 pitch in many AHJs. Verify wind-speed
map for property address. Measured roof = 65.92 SQ.
65.92 SQ $0.00 $0.00 $0.00
GEN-006 GEN ORDLAW — Ordinance / Law
(Code-Upgrade) coverage review — Coverages A,
B, C
Verify policy declarations page for Ordinance or Law
endorsement and its limit. If code-driven items in this
supplement exceed the limit, flag in cover letter and advise
insured of potential out-of-pocket. See Ordinance/Law
page for analysis.
0.00 EA $0.00 $0.00 $0.00

-- 7 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 8 of 18
Recap — Tax, O&P, and Trade Summary
Totals Breakdown
Direct Supplement (before tax) $3,335.99
Sales Tax on Supplement $255.95
Direct Supplement RCV $3,547.92
O&P Base $44,107.79
Overhead (10%) $4,410.78
Profit (10%) $4,410.78
Carrier-Paid O&P (subtracted) $0.00
O&P Reconciliation $8,821.56
Additional RCV Requested $12,369.48
Revised RCV Requested $52,929.35
Trade Summary
Trade RCV Added
GEN $286.77
RFG $3,261.15
Methodology — Three-Trade Rule. Per PDF 05
(O&P Guidelines): a general contractor''s coordination
is reasonably necessary, and 10/10 GC O&P is
warranted, when three or more distinct trades are
involved on the job. Xactimate unit prices include
subcontractor overhead but EXCLUDE GC O&P; GC
O&P is added at the estimate level.
Math reconciliation: revised RCV = carrier current RCV + direct supplement RCV + O&P reconciliation. Deductible reported but not
re-applied. Carrier-paid O&P subtracted to avoid double-counting.
How this O&P math defends against denial. Three denial themes are anticipated and addressed in this packet: (1) "Xactimate already
includes O&P" — Xactware methodology excludes GC O&P from unit prices and requires it to be added at the estimate level; (2) "You''re not
acting as a GC" — supervision, scheduling, and insurance overhead exist regardless of subcontracting structure; (3) "O&P is only for large
jobs" — industry standard ties O&P to the three-trade threshold, not a dollar threshold.

-- 8 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 9 of 18
Ordinance / Law (Code-Upgrade) Coverage Analysis
Coverage Breakdown
Coverage A — Loss to undamaged portion $0.00
Coverage B — Demolition / debris removal (undamaged) $0.00
Coverage C — Increased cost of construction $20,833.60
Total code-driven RCV $20,833.60
Endorsement limit on file $70,761.00
Overage (out-of-pocket exposure) $0.00
Within limit? Yes
Code-Driven Line Items
• OL-001 — RFG DRIP — Drip edge at eaves and rakes —
recover into Coverage B (carrier struck through; required by
current code) ($1,841.92)
• OL-003 — RFG SHTHRN — Re-nail roof deck to current
AHJ fastening pattern (4/6-nail high-wind) ($858.41)
• RFG-101 — RFG PIPELD — Pipe jack / lead boot —
REPLACE (not D&R) — 3-flange lead jack,
manufacturer-spec (OKTU8X_APR26 item RFG_PJKL)
($560.82)
• OL-002 — RFG SHTHCD — Sheathing 1/2" CDX —
recover into Coverage B (payable when incurred; conditional
on tear-off decking inspection) ($15,379.47)
• GEN-101 — GEN PERMIT — Building permit — Jenks /
Tulsa County roof re-roof permit ($217.03)
• RFG-102 — RFG RVENT — Ridge ventilation — balanced
intake/exhaust per IRC R806.2 (replace mixed turtle/box
vents with continuous ridge vent + matching soffit intake)
($1,975.95)
• FRM-001 — FRM HURCL — Hurricane / wind clip
installation at rafter-to-top-plate ($0.00)
• RFG-013 — RFG ENHF — Enhanced fastening — 6-nail
pattern per IRC R905.2.6 (+65.92 SQ) ($0.00)
• GEN-006 — GEN ORDLAW — Ordinance / Law
(Code-Upgrade) coverage review — Coverages A, B, C
($0.00)
Endorsement Status: WITHIN LIMIT
Partial tear-off paid by carrier with code-driven full-replacement triggers in this supplement. If the AHJ enforces a damage-percentage rule,
demolition of the otherwise undamaged remainder belongs in Coverage B (see PDF 07).
Code-driven cost ($20,833.60) is within the declared Ordinance or Law limit ($70,761.00).
Reading the analysis. Coverage A pays for value lost when a code-mandated demolition removes the otherwise-undamaged portion of the
structure. Coverage B pays the cost of that demolition and debris removal. Coverage C — the most common — pays the increased cost of
construction needed to bring the property up to current code. Standard replacement-cost policies do not pay these costs without an
Ordinance or Law endorsement; verify the declarations page before relying on them.

-- 9 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 10 of 18
Code / Scope Support
IRC R905.2.8.5 — Drip edge at eaves and rake edges (Oklahoma amendment)
OKLAHOMA
A drip edge shall be provided at eaves and rake edges of shingle roofs. Adjacent pieces shall overlap a minimum of 2 inches. Drip
edges shall extend a minimum of 0.25 inch below sheathing and extend back on the roof a minimum of 2 inches.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.600993
IRC R905.1.2 — Ice barrier underlayment
OKLAHOMA
In areas where there has been a history of ice forming along the eaves, an ice barrier shall be installed. Many Oklahoma AHJs also
require self-adhering polymer-modified bitumen sheet at valleys and pitch changes per local amendment / manufacturer requirement.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601017
IRC R908.5 — Reinstallation of roof coverings — fastener-holding
OKLAHOMA
Roof coverings shall be installed in compliance with the manufacturer''s instructions. Existing sheathing that does not meet minimum
fastener-holding requirements must be replaced with code-compliant sheathing prior to installation of new roof covering.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601022
IRC R703.4 / R703.8 — Flashing required at roof-to-wall intersections
OKLAHOMA
Approved corrosion-resistant flashing shall be applied at intersections of dissimilar materials and at roof-to-wall intersections. Step
flashing must be integrated behind exterior wall covering, requiring detach & reset of cladding where present.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601028
IRC R806 — Attic ventilation — minimum net free area
OKLAHOMA
Enclosed attic and rafter spaces shall have cross ventilation with a minimum net free ventilating area of 1/150 of the area being vented,
or 1/300 when at least 40% but not more than 50% of required ventilating area is at least 3 ft above the eave/cornice vents. Existing
ventilation that does not meet this ratio must be upgraded as part of the reroofing scope.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601032

-- 10 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 11 of 18
IRC R905.2.6 — Asphalt shingle fastener pattern (6-nail enhanced fastening)
OKLAHOMA
Asphalt shingles shall be fastened in accordance with the manufacturer''s installation instructions, with a minimum of four fasteners per
strip shingle. Six fasteners are required in basic wind zones ≥110 mph (3-sec gust) and on roof slopes greater than the manufacturer''s
standard maximum. Many AHJs have amended this section for tornado/high-wind regions including Oklahoma.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601036
IRC R908 — Reroofing — repair, replacement and recover requirements
OKLAHOMA
Roof recover is not permitted where existing roof or roof covering is water-soaked or has deteriorated to the point that the existing roof
or roof covering is not adequate as a base for additional roofing. Where damaged area exceeds the AHJ threshold, full replacement is
required to obtain a permit. R908.3 governs recover; R908.5 requires deteriorated sheathing be replaced before reinstallation.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601040
IRC R703.10 — Wood siding / fiber-cement nailing pattern
OKLAHOMA
Wood and fiber-cement siding shall be installed in accordance with the manufacturer''s installation instructions and the fastener
schedule of Table R703.10.1 / R703.10.2. Replacement courses must match the original fastening pattern; detach & reset of intact
courses is required to integrate step flashing behind cladding at roof-to-wall intersections.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601043
IRC R905.2.5 — Re-nail roof deck to current fastening pattern when reroofing
OKLAHOMA
Where a roof covering is removed down to the deck (full tear-off), the existing sheathing fasteners must meet current code. AHJs
commonly require re-nailing the deck to the current 4-nail or 6-nail high-wind pattern as a condition of issuing a re-roof permit. Re-nail
labor is separate from new roof-covering installation and not bundled into the shingle install line.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601046
IRC R803.1 — Roof sheathing — minimum thickness and span
OKLAHOMA
Lumber and wood structural panel sheathing shall conform to the minimum thickness for the rafter spacing per Table R803.1. For
typical 24-inch o.c. framing, minimum is 7/16-inch OSB or 1/2-inch CDX plywood. Gaps between panels shall not exceed 1/8 inch.
Sheathing that does not meet minimum thickness, has gaps above 1/8 inch, or no longer holds fasteners adequately must be replaced
before new roof covering is installed.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601049

-- 11 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 12 of 18
IRC R806.2 — Balanced attic ventilation — intake and exhaust
OKLAHOMA
Ventilation openings shall be located to provide cross ventilation. Where the 1/300 ratio is used, at least 40% but not more than 50% of
required ventilating area must be in the upper portion (within 3 ft of ridge) AND a balanced intake must exist at the eaves/soffits. Mixed
exhaust types (ridge + box + turbine) on the same attic short-circuit airflow and violate balanced ventilation; carrier scopes that re-set
existing turtle/box vents instead of installing balanced ridge intake/exhaust may fail final inspection.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601053
ASTM D8257 / D226 — Synthetic underlayment specification
STANDARDS (ASTM)
ASTM D8257 governs synthetic polymer roof underlayment; ASTM D226 governs asphalt-saturated organic felt. Shingle manufacturers
require underlayment conforming to one of these standards as a warranty condition. Synthetic underlayments rated to the shingle
warranty term (typically 30 yr) carry a premium over basic felt and are not interchangeable with the lowest-cost felt at the same line-item
price.
Source: https://www.astm.org/ · Retrieved: 2026-06-03T09:24:28.601058
Mfr Install — Starter Course — Asphalt starter course at eaves and rakes
MANUFACTURER (GAF / OWENS CORNING / CERTAINTEED / ATLAS / TAMKO)
Manufacturer installation instructions require factory-made asphalt starter strip at eaves and rakes for warranty compliance. Field-cut
three-tab starter is not permitted under most laminated shingle warranties.
Source: https://www.gaf.com/en-us/document-library · Retrieved: 2026-06-03T09:24:28.601062
Mfr Install — Hip/Ridge Cap — Manufacturer-matched hip and ridge cap shingles
MANUFACTURER
Hip and ridge cap shingles must be manufacturer-matched to the field shingle. Field-cut three-tab cap voids most laminated-shingle
warranties.
Source: https://www.gaf.com/en-us/document-library · Retrieved: 2026-06-03T09:24:28.601065
Mfr Install — Pipe Boot / Lead Jack — Pipe-jack boot replacement, not D&R
MANUFACTURER (OATEY / PERMA-BOOT / LIFETIME TOOL)
Pipe-jack boots must be REPLACED (not detached & reset) when re-roofing. The EPDM/neoprene collar bonded to the field shingle
cannot be reused once shingles below it are removed. Where the loss involves hail-damaged collars or where the existing collar shows
UV-cracking, a 3-flange lead jack provides a longer service life and meets manufacturer install requirements for a full warranty system.
Source: https://www.oatey.com/professional/roofing · Retrieved: 2026-06-03T09:24:28.601069

-- 12 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 13 of 18
OneClick Code — Address-specific code-requirement data service
MULTI-STATE (US)
OneClick Code provides address-specific reports listing enforceable code line items, permit requirements, and the locally adopted
IRC/IBC edition + amendments. Recommended in PDF 07 (Building Code & Legal Compliance) as the primary code-data lookup.
Integrating the OneClick API enables the agent to retrieve, per loss address, which upgrades are enforced and which are not —
essential evidence against carrier ''code-not-enforced'' denials.
Source: https://www.oneclickcode.com/ · Retrieved: 2026-06-03T09:24:28.601072

-- 13 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 14 of 18
Photo Appendix
No supporting photos attached at submission time. Photos will be provided upon adjuster request or as part of the conditional
documentation packet.

-- 14 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 15 of 18
Photo Needed — Pending Documentation
The following items are listed in Section B (Conditional / Pending Documentation) and require photo evidence before they can
be moved to the Payable Total.
PHOTO NEEDED FOR decking gap ≥ 1/8" close-up with tape measurement
PHOTO NEEDED FOR rotted or delaminated decking panels (post-tear-off)
PHOTO NEEDED FOR attic-ventilation NFA calculation worksheet
PHOTO NEEDED FOR existing soffit intake measurement (per slope)
PHOTO NEEDED FOR DOL-date temporary tarp invoice / receipt
PHOTO NEEDED FOR Jenks / Tulsa County roof permit receipt / application
PHOTO NEEDED FOR hail-strike density per slope (test square photos)
PHOTO NEEDED FOR drip edge missing at eaves and rakes (close-up)
PHOTO NEEDED FOR existing pipe-boot deterioration / collar UV-cracking

-- 15 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 16 of 18
PHOTO NEEDED FOR existing fascia condition at eaves and rakes
PHOTO NEEDED FOR EagleView pitch diagram confirming the steep-charge area
PHOTO NEEDED FOR confirmation of existing gutter style/color/material on each elevation — overview photo
of each gutter run with measurement tape showing profile and confirmed material (aluminum vs steel vs
copper) and finish (mill / painted / Kynar)
PHOTO NEEDED FOR existing gutter color sample / paint chip
PHOTO NEEDED FOR Ridge ventilation — balanced intake/exhaust per IRC R806.2 (replace mixed turtle/box
vents with continuous ridge vent + matching soffit intake) — see line RFG-102 (RFG RVENT).
PHOTO NEEDED FOR Emergency tarp / temporary repair at DOL — see line RFG-103 (RFG TARP).
PHOTO NEEDED FOR Paint fascia / color-match where drip edge installs — see line PNT-101 (PNT FAS).
PHOTO NEEDED FOR Hail-strike test-square density evidence (per slope) — see line RFG-104 (RFG TS).
PHOTO NEEDED FOR Gutter system verification + color match — confirm style/material/finish on each
elevation — see line GTR-101 (GTR VERIFY).
PHOTO NEEDED FOR Aluminum color match upcharge — 5% to 10% premium for non-stock color — see line
GTR-102 (GTR COLOR).
PHOTO NEEDED FOR Gutter detach & reset (or R&R) at eaves where damaged or required for roofing tie-in —
see line GTR-001 (GTR D&R).

-- 16 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 17 of 18
PHOTO NEEDED FOR Interior drywall / paint / texture — repair where storm-related leak occurred — see line
INT-001 (DRY 1/2).

-- 17 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 18 of 18
Final QA Statement
All items listed in Section A (Included in Payable Supplement Total) are supported by at least one of: carrier-scope quantity
mismatch, measurement report, official code citation, manufacturer installation requirement, or field photo. Items lacking
adequate proof at the time of submission have been moved to Section B (Conditional / Pending Documentation) and to the
red PHOTO NEEDED FOR … appendix. They are not included in the requested Additional RCV or Revised RCV.
This packet does not waive any policy term, sublimit, deductible, or coverage decision. Approval, partial approval, denial, or request for
re-inspection remains with the carrier and adjuster of record.
Prepared by Maxx Roofing & Construction LLC
maxxroofing.com · 2026-06-03

-- 18 of 18 --

', 'carrier', 1783849656, 'd7549678-20fd-42d0-a7a2-2ff30bdfe141/70e3bcb0-bad4-40e9-8adb-aaed7a952945-e1a83c92-72c0-4a4a-951e-0505949b0741.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_documents (id, package_id, kind, filename, original_name, mime_type, file_path, ocr_text, side, uploaded_at, storage_path) VALUES ('18a17166-a3a6-48fa-9edb-b99a6a093413', 'd7549678-20fd-42d0-a7a2-2ff30bdfe141', 'contractor_estimate', '7a398117-3d5c-495f-b68f-f08f08b0fc58.pdf', 'SIE_LAU_SUPPLEMENT.pdf', 'application/pdf', 'd7549678-20fd-42d0-a7a2-2ff30bdfe141/18a17166-a3a6-48fa-9edb-b99a6a093413-7a398117-3d5c-495f-b68f-f08f08b0fc58.pdf', 'Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 1 of 18
Carrier Country Financial
Claim # 600-1327756
Estimate # SIE_LAU4
Insured Sie Lau
Property 308 E 111th St S, Jenks, OK 74037
Date of Loss 2025-05-21
Date Inspected 2026-04-08
Price List OKTU8X_APR26
MAXX SUPPLEMENT
Approval-Ready. Denial-Resistant.
Carrier Current RCV
$40,559.87
Revised RCV Requested
$52,929.35
Additional RCV Requested
$12,369.48
• Deductible of $7,076.00 previously applied by carrier — not re-applied in this supplement.
• O&P strategy: reconcile_full — three-trade rule: 4 trade(s) detected (threshold ≥3 for GC O&P per PDF 05).
This MAXX SUPPLEMENT is submitted for review and approval. All requested line items are supported by carrier-scope
comparison, measurement reconciliation, code/manufacturer citations, and/or field photo evidence. Unsupported items are
excluded from the payable total and listed in the conditional / photo-needed appendix.

-- 1 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 2 of 18
Cover Letter 2026-06-03
RE Supplement to Claim 600-1327756
Insured Sie Lau
Property 308 E 111th St S, Jenks, OK 74037
Date of Loss 2025-05-21
To the adjuster of record at Country Financial:
Please find attached the MAXX SUPPLEMENT for the above-referenced claim. This packet identifies line items omitted,
under-quantified, or under-priced in the original carrier scope. Every item included in the payable total is supported by at least
one of: carrier-scope comparison, measurement reconciliation, code or manufacturer citation, or field photograph. Items
lacking adequate documentation at the time of submission are listed separately in the Conditional / Photo Needed section and
are NOT included in the requested totals.
Summary of totals:
Carrier Current RCV: $40,559.87
Direct Supplement RCV: $3,547.92
O&P Reconciliation: $8,821.56 (strategy: reconcile_full)
Additional RCV Requested: $12,369.48
Revised RCV Requested: $52,929.35
This supplement adds 4 supported line item(s):
General / Site (GEN) — 1 item(s):
• TAX-001 (TAX RECON) — Sales tax reconciliation — material tax recomputed at Jenks/Tulsa combined 8.517% with per-line
material/labor split [1.00 EA, $286.77].
Roofing (RFG) — 3 item(s):
• OL-001 (RFG DRIP) — Drip edge at eaves and rakes — recover into Coverage B (carrier struck through; required by current code)
[663.03 LF, $1,841.92].
• OL-003 (RFG SHTHRN) — Re-nail roof deck to current AHJ fastening pattern (4/6-nail high-wind) [65.92 SQ, $858.41].
• RFG-101 (RFG PIPELD) — Pipe jack / lead boot — REPLACE (not D&R) — 3-flange lead jack, manufacturer-spec (OKTU8X_APR26
item RFG_PJKL) [10.00 EA, $560.82].
This packet is submitted for review and approval. It does not waive any policy term, sublimit, deductible, or coverage decision.
Approval, partial approval, denial, or request for re-inspection remains with the carrier and adjuster of record. We remain
available to provide additional documentation, answer questions, or schedule a re-inspection at the property.

-- 2 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 3 of 18
Respectfully submitted,
Maxx Roofing & Construction LLC
Approval-Ready. Denial-Resistant.
maxxroofing.com

-- 3 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 4 of 18
Supplement Line Item Detail
A. Included in Payable Supplement Total
# Description Qty Unit Unit Price Tax RCV
OL-001 RFG DRIP — Drip edge at eaves and rakes —
recover into Coverage B (carrier struck through;
required by current code)
IRC R905.2.8.5 (Oklahoma adoption) requires drip edge at
eaves and rake edges of asphalt shingle roofs. Measured
perimeter = 663.03 LF. Carrier acknowledged this line and
struck it through into the Coverage B (code-upgrade) pool
— payable when incurred. Coverage D aggregate limit is
$70,761 with ~$54,304 of headroom available after the
carrier''s current Code Upgrade load.
663.03 LF $2.56 $144.56 $1,841.92
OL-003 RFG SHTHRN — Re-nail roof deck to current AHJ
fastening pattern (4/6-nail high-wind)
IRC R905.2.5 — where roof covering is removed down to
deck, existing deck fasteners must meet current code.
Jenks/Tulsa Co. AHJ commonly requires re-nail to 4- or
6-nail high-wind pattern as a condition of issuing the
re-roof permit. Re-nail labor is separate from new shingle
install and not bundled. Quantity = full roof area 65.92 SQ.
Code-upgrade item payable under Coverage B against the
Ordinance/Law endorsement.
65.92 SQ $12.00 $67.37 $858.41
TAX-001 TAX RECON — Sales tax reconciliation — material
tax recomputed at Jenks/Tulsa combined 8.517%
with per-line material/labor split
Oklahoma sales-tax treatment: MATERIALS are taxable at
the full Jenks combined rate (OK state 4.5% + Tulsa
County 0.367% + Jenks city 3.65% = 8.517%); LABOR,
demolition/tear-off, steep-charge labor, detach-&-reset
labor, and equipment (dumpsters / haul-off) are NOT
taxable. Carrier line base = $39,256.45 with $1,303.42
material tax applied. Per-line material/labor split applied to
the carrier scope — Shingle 60/40, Underlayment 70/30,
Ice & Water 75/25, Drip edge 65/35, Ridge cap 70/30,
Starter 80/20, Gutters 55/45, Pipe-jack flashing 60/40;
tear-off, steep charge, D&R vents/satellite, and dumpsters
scoped at 0% material — yields a taxable material base of
$18,670.72. Correct material tax at 8.517% = $1,590.19.
Carrier applied $1,303.42. Supplement the locked delta of
$286.77. (This line carries its dollar value directly as RCV;
sales tax is not layered on top of a tax line.)
1.00 EA $286.77 $0.00 $286.77

-- 4 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 5 of 18
# Description Qty Unit Unit Price Tax RCV
RFG-101 RFG PIPELD — Pipe jack / lead boot — REPLACE
(not D&R) — 3-flange lead jack, manufacturer-spec
(OKTU8X_APR26 item RFG_PJKL)
Carrier paid ''Flashing - pipe jack'' at $46.82 EA (10 EA =
$468.20) — that selector covers a generic plastic-collar
pipe-boot R&R. GAF Pro-Field Guide for Steep-Slope
Roofing and manufacturer install instructions require
REPLACEMENT (not detach & reset) when re-roofing: the
EPDM collar bonded to the field shingle cannot be reused
once the shingles below it are removed. A 3-flange lead
jack is the defensible spec for service life and warranty
compliance. OKTU8X_APR26 (April 2026 Tulsa pricing
area), item RFG_PJKL, lead-jack midpoint = $98.50 EA →
10 EA = $985.00. Net material-upgrade delta = $985.00 −
$468.20 = $516.80, plus sales tax on the material delta @
8.517% = $44.02. Locked line RCV = $560.82.
10.00 EA $56.08 $44.02 $560.82
B. Conditional / Pending Documentation
# Description Qty Unit Unit Price Tax RCV
OL-002 RFG SHTHCD — Sheathing 1/2" CDX — recover
into Coverage B (payable when incurred;
conditional on tear-off decking inspection)
IRC R803.1 / R905.2.1 — minimum nailable substrate is
7/16" OSB or 1/2" CDX with gaps ≤ 1/8". Carrier struck this
item through into Coverage B (payable when incurred).
Quantity = full roof area; payable for the SF where
post-tear-off inspection documents non-conforming
decking (gaps, rot, delamination, fastener-holding failure).
PHOTO NEEDED FOR decking gap ≥ 1/8" with tape
measurement AND any rotted/delaminated panels.
6,591.82 SF $2.15 $1,207.06 $15,379.47
GEN-101 GEN PERMIT — Building permit — Jenks / Tulsa
County roof re-roof permit
City of Jenks / Tulsa County permit is required for a
complete tear-off and re-roof on a residential property.
Typical permit fee ranges from $100 to $300 depending on
valuation. Final figure pending AHJ fee schedule
confirmation. PHOTO NEEDED FOR permit application /
receipt.
1.00 EA $200.00 $17.03 $217.03
RFG-102 RFG RVENT — Ridge ventilation — balanced
intake/exhaust per IRC R806.2 (replace mixed
turtle/box vents with continuous ridge vent +
matching soffit intake)
IRC R806.2 requires balanced ventilation with 40-50% of
NFA at the upper portion (within 3 ft of ridge). Carrier
scope re-sets existing turtle vents (6 EA) + box vents (4
EA) without addressing balance. Mixed exhaust
short-circuits airflow. Measured ridge = 214.22 LF
available for a continuous ridge vent system. Quantity
pending attic NFA calculation worksheet. PHOTO
NEEDED FOR attic-ventilation NFA calculation and
existing soffit intake measurement.
214.22 LF $8.50 $155.08 $1,975.95

-- 5 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 6 of 18
# Description Qty Unit Unit Price Tax RCV
RFG-103 RFG TARP — Emergency tarp / temporary repair at
DOL
DOL 5/21/2025 — if the insured incurred emergency tarp
or temporary-repair cost between DOL and adjuster
inspection, the cost is payable as mitigation under the
policy''s duties-after-loss clause. PHOTO NEEDED FOR
DOL-date temporary tarp invoice / receipt.
0.00 HR $0.00 $0.00 $0.00
PNT-101 PNT FAS — Paint fascia / color-match where drip
edge installs
Where new drip edge is installed at eaves and rakes,
painted fascia is disturbed and requires touch-up or full-run
paint to match. Quantity pending tear-off photos showing
fascia condition. PHOTO NEEDED FOR existing fascia
condition at eaves and rakes.
0.00 LF $0.00 $0.00 $0.00
RFG-104 RFG TS — Hail-strike test-square density evidence
(per slope)
Hail-strike density photos with 10x10 test squares per
slope establish the extent of impact damage and support
full-replacement scope. PHOTO NEEDED FOR hail-strike
density per slope (test square photos on each elevation).
0.00 EA $0.00 $0.00 $0.00
RFG-105 RFG SHGSTP — Steep charge true-up —
additional area at 10/12+ pitch (+8.71 SQ)
Carrier applied the 10/12-12/12 steep charge to 57.21 SQ;
total roof area is 65.92 SQ. If the EagleView pitch diagram
shows the full roof at 10/12+, supplement the delta of 8.71
SQ at the same unit price. PHOTO NEEDED FOR
EagleView pitch diagram confirming the steep area.
8.71 SQ $60.01 $44.52 $567.21
GTR-101 GTR VERIFY — Gutter system verification + color
match — confirm style/material/finish on each
elevation
Carrier scoped two gutter systems — 5" aluminum K-style
(294.30 LF) and 6" half-round aluminum (179.67 LF).
Confirm the existing profile, material, and finish on every
elevation so the replacement matches
like-kind-and-quality. PHOTO NEEDED FOR confirmation
of existing gutter style/color/material on each elevation —
overview photo of each gutter run with measurement tape
showing profile and confirmed material (aluminum vs steel
vs copper) and finish (mill / painted / Kynar).
0.00 EA $0.00 $0.00 $0.00
GTR-102 GTR COLOR — Aluminum color match upcharge
— 5% to 10% premium for non-stock color
Where the existing gutter finish is a non-stock /
special-order color, aluminum coil and downspout carry a
5%–10% premium over stock-color pricing. Quantity =
combined gutter run; price pending special-order
confirmation. PRICE PENDING — verify against current
ABC Supply / Beacon special-order pricing. PHOTO
NEEDED FOR existing gutter color sample / paint chip.
0.00 LF $0.00 $0.00 $0.00
GTR-001 GTR D&R — Gutter detach & reset (or R&R) at
eaves where damaged or required for roofing tie-in
Pending elevation photos and LF measurement.
0.00 LF $0.00 $0.00 $0.00

-- 6 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 7 of 18
# Description Qty Unit Unit Price Tax RCV
INT-001 DRY 1/2 — Interior drywall / paint / texture — repair
where storm-related leak occurred
Conditional pending interior moisture documentation,
photos, and room measurements.
0.00 SF $0.00 $0.00 $0.00
GEN-002 GEN ENVCTL — Environmental controls —
zip-wall dust barrier / negative air / air scrubber
Required when interior repairs follow roof leak or tear-off
debris exposure. Verify scope of interior work before
quantifying days.
0.00 DAY $0.00 $0.00 $0.00
GEN-003 FCP MASK — Floor / surface protection — RAM
board or plastic in work areas
Required to protect undamaged finished surfaces during
interior repairs and material movement. Quantify by SF of
protected path/area.
0.00 SF $0.00 $0.00 $0.00
GEN-004 GEN DR — Detach & reset non-damaged fixtures
(toilets, sinks, light fixtures, outlet covers, cabinets)
Non-damaged fixtures must be detached and reset to
access damaged surfaces. Quantify each fixture present in
affected rooms.
0.00 EA $0.00 $0.00 $0.00
GEN-005 GEN PROJM — Project supervision / job-related
overhead (site management, monitoring logs)
Job-related overhead per Xactimate guidance — separate
line items for project managers and on-site supervision.
Not included in GC O&P markup or unit prices.
0.00 DAY $0.00 $0.00 $0.00
DMO-002 DMO DUMPF — Dump fees / disposal — not
bundled into removal line items
Verify carrier scope explicitly excludes dump/disposal fees.
Apply local landfill rates for 65.92 SQ of tear-off +
code-driven add-ons.
0.00 EA $0.00 $0.00 $0.00
FRM-001 FRM HURCL — Hurricane / wind clip installation at
rafter-to-top-plate
Conditional — verify AHJ amendment requires hurricane
clips when reroofing or when more than 50% of roof
framing is exposed.
0.00 EA $0.00 $0.00 $0.00
RFG-013 RFG ENHF — Enhanced fastening — 6-nail pattern
per IRC R905.2.6 (+65.92 SQ)
IRC R905.2.6 / Table R905.2.6.1 mandates 6 fasteners
per shingle in basic wind zones ≥110 mph (3-sec gust) and
on roofs with >4:12 pitch in many AHJs. Verify wind-speed
map for property address. Measured roof = 65.92 SQ.
65.92 SQ $0.00 $0.00 $0.00
GEN-006 GEN ORDLAW — Ordinance / Law
(Code-Upgrade) coverage review — Coverages A,
B, C
Verify policy declarations page for Ordinance or Law
endorsement and its limit. If code-driven items in this
supplement exceed the limit, flag in cover letter and advise
insured of potential out-of-pocket. See Ordinance/Law
page for analysis.
0.00 EA $0.00 $0.00 $0.00

-- 7 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 8 of 18
Recap — Tax, O&P, and Trade Summary
Totals Breakdown
Direct Supplement (before tax) $3,335.99
Sales Tax on Supplement $255.95
Direct Supplement RCV $3,547.92
O&P Base $44,107.79
Overhead (10%) $4,410.78
Profit (10%) $4,410.78
Carrier-Paid O&P (subtracted) $0.00
O&P Reconciliation $8,821.56
Additional RCV Requested $12,369.48
Revised RCV Requested $52,929.35
Trade Summary
Trade RCV Added
GEN $286.77
RFG $3,261.15
Methodology — Three-Trade Rule. Per PDF 05
(O&P Guidelines): a general contractor''s coordination
is reasonably necessary, and 10/10 GC O&P is
warranted, when three or more distinct trades are
involved on the job. Xactimate unit prices include
subcontractor overhead but EXCLUDE GC O&P; GC
O&P is added at the estimate level.
Math reconciliation: revised RCV = carrier current RCV + direct supplement RCV + O&P reconciliation. Deductible reported but not
re-applied. Carrier-paid O&P subtracted to avoid double-counting.
How this O&P math defends against denial. Three denial themes are anticipated and addressed in this packet: (1) "Xactimate already
includes O&P" — Xactware methodology excludes GC O&P from unit prices and requires it to be added at the estimate level; (2) "You''re not
acting as a GC" — supervision, scheduling, and insurance overhead exist regardless of subcontracting structure; (3) "O&P is only for large
jobs" — industry standard ties O&P to the three-trade threshold, not a dollar threshold.

-- 8 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 9 of 18
Ordinance / Law (Code-Upgrade) Coverage Analysis
Coverage Breakdown
Coverage A — Loss to undamaged portion $0.00
Coverage B — Demolition / debris removal (undamaged) $0.00
Coverage C — Increased cost of construction $20,833.60
Total code-driven RCV $20,833.60
Endorsement limit on file $70,761.00
Overage (out-of-pocket exposure) $0.00
Within limit? Yes
Code-Driven Line Items
• OL-001 — RFG DRIP — Drip edge at eaves and rakes —
recover into Coverage B (carrier struck through; required by
current code) ($1,841.92)
• OL-003 — RFG SHTHRN — Re-nail roof deck to current
AHJ fastening pattern (4/6-nail high-wind) ($858.41)
• RFG-101 — RFG PIPELD — Pipe jack / lead boot —
REPLACE (not D&R) — 3-flange lead jack,
manufacturer-spec (OKTU8X_APR26 item RFG_PJKL)
($560.82)
• OL-002 — RFG SHTHCD — Sheathing 1/2" CDX —
recover into Coverage B (payable when incurred; conditional
on tear-off decking inspection) ($15,379.47)
• GEN-101 — GEN PERMIT — Building permit — Jenks /
Tulsa County roof re-roof permit ($217.03)
• RFG-102 — RFG RVENT — Ridge ventilation — balanced
intake/exhaust per IRC R806.2 (replace mixed turtle/box
vents with continuous ridge vent + matching soffit intake)
($1,975.95)
• FRM-001 — FRM HURCL — Hurricane / wind clip
installation at rafter-to-top-plate ($0.00)
• RFG-013 — RFG ENHF — Enhanced fastening — 6-nail
pattern per IRC R905.2.6 (+65.92 SQ) ($0.00)
• GEN-006 — GEN ORDLAW — Ordinance / Law
(Code-Upgrade) coverage review — Coverages A, B, C
($0.00)
Endorsement Status: WITHIN LIMIT
Partial tear-off paid by carrier with code-driven full-replacement triggers in this supplement. If the AHJ enforces a damage-percentage rule,
demolition of the otherwise undamaged remainder belongs in Coverage B (see PDF 07).
Code-driven cost ($20,833.60) is within the declared Ordinance or Law limit ($70,761.00).
Reading the analysis. Coverage A pays for value lost when a code-mandated demolition removes the otherwise-undamaged portion of the
structure. Coverage B pays the cost of that demolition and debris removal. Coverage C — the most common — pays the increased cost of
construction needed to bring the property up to current code. Standard replacement-cost policies do not pay these costs without an
Ordinance or Law endorsement; verify the declarations page before relying on them.

-- 9 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 10 of 18
Code / Scope Support
IRC R905.2.8.5 — Drip edge at eaves and rake edges (Oklahoma amendment)
OKLAHOMA
A drip edge shall be provided at eaves and rake edges of shingle roofs. Adjacent pieces shall overlap a minimum of 2 inches. Drip
edges shall extend a minimum of 0.25 inch below sheathing and extend back on the roof a minimum of 2 inches.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.600993
IRC R905.1.2 — Ice barrier underlayment
OKLAHOMA
In areas where there has been a history of ice forming along the eaves, an ice barrier shall be installed. Many Oklahoma AHJs also
require self-adhering polymer-modified bitumen sheet at valleys and pitch changes per local amendment / manufacturer requirement.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601017
IRC R908.5 — Reinstallation of roof coverings — fastener-holding
OKLAHOMA
Roof coverings shall be installed in compliance with the manufacturer''s instructions. Existing sheathing that does not meet minimum
fastener-holding requirements must be replaced with code-compliant sheathing prior to installation of new roof covering.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601022
IRC R703.4 / R703.8 — Flashing required at roof-to-wall intersections
OKLAHOMA
Approved corrosion-resistant flashing shall be applied at intersections of dissimilar materials and at roof-to-wall intersections. Step
flashing must be integrated behind exterior wall covering, requiring detach & reset of cladding where present.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601028
IRC R806 — Attic ventilation — minimum net free area
OKLAHOMA
Enclosed attic and rafter spaces shall have cross ventilation with a minimum net free ventilating area of 1/150 of the area being vented,
or 1/300 when at least 40% but not more than 50% of required ventilating area is at least 3 ft above the eave/cornice vents. Existing
ventilation that does not meet this ratio must be upgraded as part of the reroofing scope.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601032

-- 10 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 11 of 18
IRC R905.2.6 — Asphalt shingle fastener pattern (6-nail enhanced fastening)
OKLAHOMA
Asphalt shingles shall be fastened in accordance with the manufacturer''s installation instructions, with a minimum of four fasteners per
strip shingle. Six fasteners are required in basic wind zones ≥110 mph (3-sec gust) and on roof slopes greater than the manufacturer''s
standard maximum. Many AHJs have amended this section for tornado/high-wind regions including Oklahoma.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601036
IRC R908 — Reroofing — repair, replacement and recover requirements
OKLAHOMA
Roof recover is not permitted where existing roof or roof covering is water-soaked or has deteriorated to the point that the existing roof
or roof covering is not adequate as a base for additional roofing. Where damaged area exceeds the AHJ threshold, full replacement is
required to obtain a permit. R908.3 governs recover; R908.5 requires deteriorated sheathing be replaced before reinstallation.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601040
IRC R703.10 — Wood siding / fiber-cement nailing pattern
OKLAHOMA
Wood and fiber-cement siding shall be installed in accordance with the manufacturer''s installation instructions and the fastener
schedule of Table R703.10.1 / R703.10.2. Replacement courses must match the original fastening pattern; detach & reset of intact
courses is required to integrate step flashing behind cladding at roof-to-wall intersections.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601043
IRC R905.2.5 — Re-nail roof deck to current fastening pattern when reroofing
OKLAHOMA
Where a roof covering is removed down to the deck (full tear-off), the existing sheathing fasteners must meet current code. AHJs
commonly require re-nailing the deck to the current 4-nail or 6-nail high-wind pattern as a condition of issuing a re-roof permit. Re-nail
labor is separate from new roof-covering installation and not bundled into the shingle install line.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601046
IRC R803.1 — Roof sheathing — minimum thickness and span
OKLAHOMA
Lumber and wood structural panel sheathing shall conform to the minimum thickness for the rafter spacing per Table R803.1. For
typical 24-inch o.c. framing, minimum is 7/16-inch OSB or 1/2-inch CDX plywood. Gaps between panels shall not exceed 1/8 inch.
Sheathing that does not meet minimum thickness, has gaps above 1/8 inch, or no longer holds fasteners adequately must be replaced
before new roof covering is installed.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601049

-- 11 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 12 of 18
IRC R806.2 — Balanced attic ventilation — intake and exhaust
OKLAHOMA
Ventilation openings shall be located to provide cross ventilation. Where the 1/300 ratio is used, at least 40% but not more than 50% of
required ventilating area must be in the upper portion (within 3 ft of ridge) AND a balanced intake must exist at the eaves/soffits. Mixed
exhaust types (ridge + box + turbine) on the same attic short-circuit airflow and violate balanced ventilation; carrier scopes that re-set
existing turtle/box vents instead of installing balanced ridge intake/exhaust may fail final inspection.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601053
ASTM D8257 / D226 — Synthetic underlayment specification
STANDARDS (ASTM)
ASTM D8257 governs synthetic polymer roof underlayment; ASTM D226 governs asphalt-saturated organic felt. Shingle manufacturers
require underlayment conforming to one of these standards as a warranty condition. Synthetic underlayments rated to the shingle
warranty term (typically 30 yr) carry a premium over basic felt and are not interchangeable with the lowest-cost felt at the same line-item
price.
Source: https://www.astm.org/ · Retrieved: 2026-06-03T09:24:28.601058
Mfr Install — Starter Course — Asphalt starter course at eaves and rakes
MANUFACTURER (GAF / OWENS CORNING / CERTAINTEED / ATLAS / TAMKO)
Manufacturer installation instructions require factory-made asphalt starter strip at eaves and rakes for warranty compliance. Field-cut
three-tab starter is not permitted under most laminated shingle warranties.
Source: https://www.gaf.com/en-us/document-library · Retrieved: 2026-06-03T09:24:28.601062
Mfr Install — Hip/Ridge Cap — Manufacturer-matched hip and ridge cap shingles
MANUFACTURER
Hip and ridge cap shingles must be manufacturer-matched to the field shingle. Field-cut three-tab cap voids most laminated-shingle
warranties.
Source: https://www.gaf.com/en-us/document-library · Retrieved: 2026-06-03T09:24:28.601065
Mfr Install — Pipe Boot / Lead Jack — Pipe-jack boot replacement, not D&R
MANUFACTURER (OATEY / PERMA-BOOT / LIFETIME TOOL)
Pipe-jack boots must be REPLACED (not detached & reset) when re-roofing. The EPDM/neoprene collar bonded to the field shingle
cannot be reused once shingles below it are removed. Where the loss involves hail-damaged collars or where the existing collar shows
UV-cracking, a 3-flange lead jack provides a longer service life and meets manufacturer install requirements for a full warranty system.
Source: https://www.oatey.com/professional/roofing · Retrieved: 2026-06-03T09:24:28.601069

-- 12 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 13 of 18
OneClick Code — Address-specific code-requirement data service
MULTI-STATE (US)
OneClick Code provides address-specific reports listing enforceable code line items, permit requirements, and the locally adopted
IRC/IBC edition + amendments. Recommended in PDF 07 (Building Code & Legal Compliance) as the primary code-data lookup.
Integrating the OneClick API enables the agent to retrieve, per loss address, which upgrades are enforced and which are not —
essential evidence against carrier ''code-not-enforced'' denials.
Source: https://www.oneclickcode.com/ · Retrieved: 2026-06-03T09:24:28.601072

-- 13 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 14 of 18
Photo Appendix
No supporting photos attached at submission time. Photos will be provided upon adjuster request or as part of the conditional
documentation packet.

-- 14 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 15 of 18
Photo Needed — Pending Documentation
The following items are listed in Section B (Conditional / Pending Documentation) and require photo evidence before they can
be moved to the Payable Total.
PHOTO NEEDED FOR decking gap ≥ 1/8" close-up with tape measurement
PHOTO NEEDED FOR rotted or delaminated decking panels (post-tear-off)
PHOTO NEEDED FOR attic-ventilation NFA calculation worksheet
PHOTO NEEDED FOR existing soffit intake measurement (per slope)
PHOTO NEEDED FOR DOL-date temporary tarp invoice / receipt
PHOTO NEEDED FOR Jenks / Tulsa County roof permit receipt / application
PHOTO NEEDED FOR hail-strike density per slope (test square photos)
PHOTO NEEDED FOR drip edge missing at eaves and rakes (close-up)
PHOTO NEEDED FOR existing pipe-boot deterioration / collar UV-cracking

-- 15 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 16 of 18
PHOTO NEEDED FOR existing fascia condition at eaves and rakes
PHOTO NEEDED FOR EagleView pitch diagram confirming the steep-charge area
PHOTO NEEDED FOR confirmation of existing gutter style/color/material on each elevation — overview photo
of each gutter run with measurement tape showing profile and confirmed material (aluminum vs steel vs
copper) and finish (mill / painted / Kynar)
PHOTO NEEDED FOR existing gutter color sample / paint chip
PHOTO NEEDED FOR Ridge ventilation — balanced intake/exhaust per IRC R806.2 (replace mixed turtle/box
vents with continuous ridge vent + matching soffit intake) — see line RFG-102 (RFG RVENT).
PHOTO NEEDED FOR Emergency tarp / temporary repair at DOL — see line RFG-103 (RFG TARP).
PHOTO NEEDED FOR Paint fascia / color-match where drip edge installs — see line PNT-101 (PNT FAS).
PHOTO NEEDED FOR Hail-strike test-square density evidence (per slope) — see line RFG-104 (RFG TS).
PHOTO NEEDED FOR Gutter system verification + color match — confirm style/material/finish on each
elevation — see line GTR-101 (GTR VERIFY).
PHOTO NEEDED FOR Aluminum color match upcharge — 5% to 10% premium for non-stock color — see line
GTR-102 (GTR COLOR).
PHOTO NEEDED FOR Gutter detach & reset (or R&R) at eaves where damaged or required for roofing tie-in —
see line GTR-001 (GTR D&R).

-- 16 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 17 of 18
PHOTO NEEDED FOR Interior drywall / paint / texture — repair where storm-related leak occurred — see line
INT-001 (DRY 1/2).

-- 17 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 18 of 18
Final QA Statement
All items listed in Section A (Included in Payable Supplement Total) are supported by at least one of: carrier-scope quantity
mismatch, measurement report, official code citation, manufacturer installation requirement, or field photo. Items lacking
adequate proof at the time of submission have been moved to Section B (Conditional / Pending Documentation) and to the
red PHOTO NEEDED FOR … appendix. They are not included in the requested Additional RCV or Revised RCV.
This packet does not waive any policy term, sublimit, deductible, or coverage decision. Approval, partial approval, denial, or request for
re-inspection remains with the carrier and adjuster of record.
Prepared by Maxx Roofing & Construction LLC
maxxroofing.com · 2026-06-03

-- 18 of 18 --

', 'contractor', 1783849675, 'd7549678-20fd-42d0-a7a2-2ff30bdfe141/18a17166-a3a6-48fa-9edb-b99a6a093413-7a398117-3d5c-495f-b68f-f08f08b0fc58.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_documents (id, package_id, kind, filename, original_name, mime_type, file_path, ocr_text, side, uploaded_at, storage_path) VALUES ('a99939c3-8afc-46c0-bed8-4c259e9dcd7d', 'bc5fcbd5-e674-4523-9d97-509bea219190', 'denial_letter', 'a4b5363b-8972-4414-a834-6ed364a392bb.pdf', 'SIE_LAU_SUPPLEMENT.pdf', 'application/pdf', 'bc5fcbd5-e674-4523-9d97-509bea219190/a99939c3-8afc-46c0-bed8-4c259e9dcd7d-a4b5363b-8972-4414-a834-6ed364a392bb.pdf', 'Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 1 of 18
Carrier Country Financial
Claim # 600-1327756
Estimate # SIE_LAU4
Insured Sie Lau
Property 308 E 111th St S, Jenks, OK 74037
Date of Loss 2025-05-21
Date Inspected 2026-04-08
Price List OKTU8X_APR26
MAXX SUPPLEMENT
Approval-Ready. Denial-Resistant.
Carrier Current RCV
$40,559.87
Revised RCV Requested
$52,929.35
Additional RCV Requested
$12,369.48
• Deductible of $7,076.00 previously applied by carrier — not re-applied in this supplement.
• O&P strategy: reconcile_full — three-trade rule: 4 trade(s) detected (threshold ≥3 for GC O&P per PDF 05).
This MAXX SUPPLEMENT is submitted for review and approval. All requested line items are supported by carrier-scope
comparison, measurement reconciliation, code/manufacturer citations, and/or field photo evidence. Unsupported items are
excluded from the payable total and listed in the conditional / photo-needed appendix.

-- 1 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 2 of 18
Cover Letter 2026-06-03
RE Supplement to Claim 600-1327756
Insured Sie Lau
Property 308 E 111th St S, Jenks, OK 74037
Date of Loss 2025-05-21
To the adjuster of record at Country Financial:
Please find attached the MAXX SUPPLEMENT for the above-referenced claim. This packet identifies line items omitted,
under-quantified, or under-priced in the original carrier scope. Every item included in the payable total is supported by at least
one of: carrier-scope comparison, measurement reconciliation, code or manufacturer citation, or field photograph. Items
lacking adequate documentation at the time of submission are listed separately in the Conditional / Photo Needed section and
are NOT included in the requested totals.
Summary of totals:
Carrier Current RCV: $40,559.87
Direct Supplement RCV: $3,547.92
O&P Reconciliation: $8,821.56 (strategy: reconcile_full)
Additional RCV Requested: $12,369.48
Revised RCV Requested: $52,929.35
This supplement adds 4 supported line item(s):
General / Site (GEN) — 1 item(s):
• TAX-001 (TAX RECON) — Sales tax reconciliation — material tax recomputed at Jenks/Tulsa combined 8.517% with per-line
material/labor split [1.00 EA, $286.77].
Roofing (RFG) — 3 item(s):
• OL-001 (RFG DRIP) — Drip edge at eaves and rakes — recover into Coverage B (carrier struck through; required by current code)
[663.03 LF, $1,841.92].
• OL-003 (RFG SHTHRN) — Re-nail roof deck to current AHJ fastening pattern (4/6-nail high-wind) [65.92 SQ, $858.41].
• RFG-101 (RFG PIPELD) — Pipe jack / lead boot — REPLACE (not D&R) — 3-flange lead jack, manufacturer-spec (OKTU8X_APR26
item RFG_PJKL) [10.00 EA, $560.82].
This packet is submitted for review and approval. It does not waive any policy term, sublimit, deductible, or coverage decision.
Approval, partial approval, denial, or request for re-inspection remains with the carrier and adjuster of record. We remain
available to provide additional documentation, answer questions, or schedule a re-inspection at the property.

-- 2 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 3 of 18
Respectfully submitted,
Maxx Roofing & Construction LLC
Approval-Ready. Denial-Resistant.
maxxroofing.com

-- 3 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 4 of 18
Supplement Line Item Detail
A. Included in Payable Supplement Total
# Description Qty Unit Unit Price Tax RCV
OL-001 RFG DRIP — Drip edge at eaves and rakes —
recover into Coverage B (carrier struck through;
required by current code)
IRC R905.2.8.5 (Oklahoma adoption) requires drip edge at
eaves and rake edges of asphalt shingle roofs. Measured
perimeter = 663.03 LF. Carrier acknowledged this line and
struck it through into the Coverage B (code-upgrade) pool
— payable when incurred. Coverage D aggregate limit is
$70,761 with ~$54,304 of headroom available after the
carrier''s current Code Upgrade load.
663.03 LF $2.56 $144.56 $1,841.92
OL-003 RFG SHTHRN — Re-nail roof deck to current AHJ
fastening pattern (4/6-nail high-wind)
IRC R905.2.5 — where roof covering is removed down to
deck, existing deck fasteners must meet current code.
Jenks/Tulsa Co. AHJ commonly requires re-nail to 4- or
6-nail high-wind pattern as a condition of issuing the
re-roof permit. Re-nail labor is separate from new shingle
install and not bundled. Quantity = full roof area 65.92 SQ.
Code-upgrade item payable under Coverage B against the
Ordinance/Law endorsement.
65.92 SQ $12.00 $67.37 $858.41
TAX-001 TAX RECON — Sales tax reconciliation — material
tax recomputed at Jenks/Tulsa combined 8.517%
with per-line material/labor split
Oklahoma sales-tax treatment: MATERIALS are taxable at
the full Jenks combined rate (OK state 4.5% + Tulsa
County 0.367% + Jenks city 3.65% = 8.517%); LABOR,
demolition/tear-off, steep-charge labor, detach-&-reset
labor, and equipment (dumpsters / haul-off) are NOT
taxable. Carrier line base = $39,256.45 with $1,303.42
material tax applied. Per-line material/labor split applied to
the carrier scope — Shingle 60/40, Underlayment 70/30,
Ice & Water 75/25, Drip edge 65/35, Ridge cap 70/30,
Starter 80/20, Gutters 55/45, Pipe-jack flashing 60/40;
tear-off, steep charge, D&R vents/satellite, and dumpsters
scoped at 0% material — yields a taxable material base of
$18,670.72. Correct material tax at 8.517% = $1,590.19.
Carrier applied $1,303.42. Supplement the locked delta of
$286.77. (This line carries its dollar value directly as RCV;
sales tax is not layered on top of a tax line.)
1.00 EA $286.77 $0.00 $286.77

-- 4 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 5 of 18
# Description Qty Unit Unit Price Tax RCV
RFG-101 RFG PIPELD — Pipe jack / lead boot — REPLACE
(not D&R) — 3-flange lead jack, manufacturer-spec
(OKTU8X_APR26 item RFG_PJKL)
Carrier paid ''Flashing - pipe jack'' at $46.82 EA (10 EA =
$468.20) — that selector covers a generic plastic-collar
pipe-boot R&R. GAF Pro-Field Guide for Steep-Slope
Roofing and manufacturer install instructions require
REPLACEMENT (not detach & reset) when re-roofing: the
EPDM collar bonded to the field shingle cannot be reused
once the shingles below it are removed. A 3-flange lead
jack is the defensible spec for service life and warranty
compliance. OKTU8X_APR26 (April 2026 Tulsa pricing
area), item RFG_PJKL, lead-jack midpoint = $98.50 EA →
10 EA = $985.00. Net material-upgrade delta = $985.00 −
$468.20 = $516.80, plus sales tax on the material delta @
8.517% = $44.02. Locked line RCV = $560.82.
10.00 EA $56.08 $44.02 $560.82
B. Conditional / Pending Documentation
# Description Qty Unit Unit Price Tax RCV
OL-002 RFG SHTHCD — Sheathing 1/2" CDX — recover
into Coverage B (payable when incurred;
conditional on tear-off decking inspection)
IRC R803.1 / R905.2.1 — minimum nailable substrate is
7/16" OSB or 1/2" CDX with gaps ≤ 1/8". Carrier struck this
item through into Coverage B (payable when incurred).
Quantity = full roof area; payable for the SF where
post-tear-off inspection documents non-conforming
decking (gaps, rot, delamination, fastener-holding failure).
PHOTO NEEDED FOR decking gap ≥ 1/8" with tape
measurement AND any rotted/delaminated panels.
6,591.82 SF $2.15 $1,207.06 $15,379.47
GEN-101 GEN PERMIT — Building permit — Jenks / Tulsa
County roof re-roof permit
City of Jenks / Tulsa County permit is required for a
complete tear-off and re-roof on a residential property.
Typical permit fee ranges from $100 to $300 depending on
valuation. Final figure pending AHJ fee schedule
confirmation. PHOTO NEEDED FOR permit application /
receipt.
1.00 EA $200.00 $17.03 $217.03
RFG-102 RFG RVENT — Ridge ventilation — balanced
intake/exhaust per IRC R806.2 (replace mixed
turtle/box vents with continuous ridge vent +
matching soffit intake)
IRC R806.2 requires balanced ventilation with 40-50% of
NFA at the upper portion (within 3 ft of ridge). Carrier
scope re-sets existing turtle vents (6 EA) + box vents (4
EA) without addressing balance. Mixed exhaust
short-circuits airflow. Measured ridge = 214.22 LF
available for a continuous ridge vent system. Quantity
pending attic NFA calculation worksheet. PHOTO
NEEDED FOR attic-ventilation NFA calculation and
existing soffit intake measurement.
214.22 LF $8.50 $155.08 $1,975.95

-- 5 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 6 of 18
# Description Qty Unit Unit Price Tax RCV
RFG-103 RFG TARP — Emergency tarp / temporary repair at
DOL
DOL 5/21/2025 — if the insured incurred emergency tarp
or temporary-repair cost between DOL and adjuster
inspection, the cost is payable as mitigation under the
policy''s duties-after-loss clause. PHOTO NEEDED FOR
DOL-date temporary tarp invoice / receipt.
0.00 HR $0.00 $0.00 $0.00
PNT-101 PNT FAS — Paint fascia / color-match where drip
edge installs
Where new drip edge is installed at eaves and rakes,
painted fascia is disturbed and requires touch-up or full-run
paint to match. Quantity pending tear-off photos showing
fascia condition. PHOTO NEEDED FOR existing fascia
condition at eaves and rakes.
0.00 LF $0.00 $0.00 $0.00
RFG-104 RFG TS — Hail-strike test-square density evidence
(per slope)
Hail-strike density photos with 10x10 test squares per
slope establish the extent of impact damage and support
full-replacement scope. PHOTO NEEDED FOR hail-strike
density per slope (test square photos on each elevation).
0.00 EA $0.00 $0.00 $0.00
RFG-105 RFG SHGSTP — Steep charge true-up —
additional area at 10/12+ pitch (+8.71 SQ)
Carrier applied the 10/12-12/12 steep charge to 57.21 SQ;
total roof area is 65.92 SQ. If the EagleView pitch diagram
shows the full roof at 10/12+, supplement the delta of 8.71
SQ at the same unit price. PHOTO NEEDED FOR
EagleView pitch diagram confirming the steep area.
8.71 SQ $60.01 $44.52 $567.21
GTR-101 GTR VERIFY — Gutter system verification + color
match — confirm style/material/finish on each
elevation
Carrier scoped two gutter systems — 5" aluminum K-style
(294.30 LF) and 6" half-round aluminum (179.67 LF).
Confirm the existing profile, material, and finish on every
elevation so the replacement matches
like-kind-and-quality. PHOTO NEEDED FOR confirmation
of existing gutter style/color/material on each elevation —
overview photo of each gutter run with measurement tape
showing profile and confirmed material (aluminum vs steel
vs copper) and finish (mill / painted / Kynar).
0.00 EA $0.00 $0.00 $0.00
GTR-102 GTR COLOR — Aluminum color match upcharge
— 5% to 10% premium for non-stock color
Where the existing gutter finish is a non-stock /
special-order color, aluminum coil and downspout carry a
5%–10% premium over stock-color pricing. Quantity =
combined gutter run; price pending special-order
confirmation. PRICE PENDING — verify against current
ABC Supply / Beacon special-order pricing. PHOTO
NEEDED FOR existing gutter color sample / paint chip.
0.00 LF $0.00 $0.00 $0.00
GTR-001 GTR D&R — Gutter detach & reset (or R&R) at
eaves where damaged or required for roofing tie-in
Pending elevation photos and LF measurement.
0.00 LF $0.00 $0.00 $0.00

-- 6 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 7 of 18
# Description Qty Unit Unit Price Tax RCV
INT-001 DRY 1/2 — Interior drywall / paint / texture — repair
where storm-related leak occurred
Conditional pending interior moisture documentation,
photos, and room measurements.
0.00 SF $0.00 $0.00 $0.00
GEN-002 GEN ENVCTL — Environmental controls —
zip-wall dust barrier / negative air / air scrubber
Required when interior repairs follow roof leak or tear-off
debris exposure. Verify scope of interior work before
quantifying days.
0.00 DAY $0.00 $0.00 $0.00
GEN-003 FCP MASK — Floor / surface protection — RAM
board or plastic in work areas
Required to protect undamaged finished surfaces during
interior repairs and material movement. Quantify by SF of
protected path/area.
0.00 SF $0.00 $0.00 $0.00
GEN-004 GEN DR — Detach & reset non-damaged fixtures
(toilets, sinks, light fixtures, outlet covers, cabinets)
Non-damaged fixtures must be detached and reset to
access damaged surfaces. Quantify each fixture present in
affected rooms.
0.00 EA $0.00 $0.00 $0.00
GEN-005 GEN PROJM — Project supervision / job-related
overhead (site management, monitoring logs)
Job-related overhead per Xactimate guidance — separate
line items for project managers and on-site supervision.
Not included in GC O&P markup or unit prices.
0.00 DAY $0.00 $0.00 $0.00
DMO-002 DMO DUMPF — Dump fees / disposal — not
bundled into removal line items
Verify carrier scope explicitly excludes dump/disposal fees.
Apply local landfill rates for 65.92 SQ of tear-off +
code-driven add-ons.
0.00 EA $0.00 $0.00 $0.00
FRM-001 FRM HURCL — Hurricane / wind clip installation at
rafter-to-top-plate
Conditional — verify AHJ amendment requires hurricane
clips when reroofing or when more than 50% of roof
framing is exposed.
0.00 EA $0.00 $0.00 $0.00
RFG-013 RFG ENHF — Enhanced fastening — 6-nail pattern
per IRC R905.2.6 (+65.92 SQ)
IRC R905.2.6 / Table R905.2.6.1 mandates 6 fasteners
per shingle in basic wind zones ≥110 mph (3-sec gust) and
on roofs with >4:12 pitch in many AHJs. Verify wind-speed
map for property address. Measured roof = 65.92 SQ.
65.92 SQ $0.00 $0.00 $0.00
GEN-006 GEN ORDLAW — Ordinance / Law
(Code-Upgrade) coverage review — Coverages A,
B, C
Verify policy declarations page for Ordinance or Law
endorsement and its limit. If code-driven items in this
supplement exceed the limit, flag in cover letter and advise
insured of potential out-of-pocket. See Ordinance/Law
page for analysis.
0.00 EA $0.00 $0.00 $0.00

-- 7 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 8 of 18
Recap — Tax, O&P, and Trade Summary
Totals Breakdown
Direct Supplement (before tax) $3,335.99
Sales Tax on Supplement $255.95
Direct Supplement RCV $3,547.92
O&P Base $44,107.79
Overhead (10%) $4,410.78
Profit (10%) $4,410.78
Carrier-Paid O&P (subtracted) $0.00
O&P Reconciliation $8,821.56
Additional RCV Requested $12,369.48
Revised RCV Requested $52,929.35
Trade Summary
Trade RCV Added
GEN $286.77
RFG $3,261.15
Methodology — Three-Trade Rule. Per PDF 05
(O&P Guidelines): a general contractor''s coordination
is reasonably necessary, and 10/10 GC O&P is
warranted, when three or more distinct trades are
involved on the job. Xactimate unit prices include
subcontractor overhead but EXCLUDE GC O&P; GC
O&P is added at the estimate level.
Math reconciliation: revised RCV = carrier current RCV + direct supplement RCV + O&P reconciliation. Deductible reported but not
re-applied. Carrier-paid O&P subtracted to avoid double-counting.
How this O&P math defends against denial. Three denial themes are anticipated and addressed in this packet: (1) "Xactimate already
includes O&P" — Xactware methodology excludes GC O&P from unit prices and requires it to be added at the estimate level; (2) "You''re not
acting as a GC" — supervision, scheduling, and insurance overhead exist regardless of subcontracting structure; (3) "O&P is only for large
jobs" — industry standard ties O&P to the three-trade threshold, not a dollar threshold.

-- 8 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 9 of 18
Ordinance / Law (Code-Upgrade) Coverage Analysis
Coverage Breakdown
Coverage A — Loss to undamaged portion $0.00
Coverage B — Demolition / debris removal (undamaged) $0.00
Coverage C — Increased cost of construction $20,833.60
Total code-driven RCV $20,833.60
Endorsement limit on file $70,761.00
Overage (out-of-pocket exposure) $0.00
Within limit? Yes
Code-Driven Line Items
• OL-001 — RFG DRIP — Drip edge at eaves and rakes —
recover into Coverage B (carrier struck through; required by
current code) ($1,841.92)
• OL-003 — RFG SHTHRN — Re-nail roof deck to current
AHJ fastening pattern (4/6-nail high-wind) ($858.41)
• RFG-101 — RFG PIPELD — Pipe jack / lead boot —
REPLACE (not D&R) — 3-flange lead jack,
manufacturer-spec (OKTU8X_APR26 item RFG_PJKL)
($560.82)
• OL-002 — RFG SHTHCD — Sheathing 1/2" CDX —
recover into Coverage B (payable when incurred; conditional
on tear-off decking inspection) ($15,379.47)
• GEN-101 — GEN PERMIT — Building permit — Jenks /
Tulsa County roof re-roof permit ($217.03)
• RFG-102 — RFG RVENT — Ridge ventilation — balanced
intake/exhaust per IRC R806.2 (replace mixed turtle/box
vents with continuous ridge vent + matching soffit intake)
($1,975.95)
• FRM-001 — FRM HURCL — Hurricane / wind clip
installation at rafter-to-top-plate ($0.00)
• RFG-013 — RFG ENHF — Enhanced fastening — 6-nail
pattern per IRC R905.2.6 (+65.92 SQ) ($0.00)
• GEN-006 — GEN ORDLAW — Ordinance / Law
(Code-Upgrade) coverage review — Coverages A, B, C
($0.00)
Endorsement Status: WITHIN LIMIT
Partial tear-off paid by carrier with code-driven full-replacement triggers in this supplement. If the AHJ enforces a damage-percentage rule,
demolition of the otherwise undamaged remainder belongs in Coverage B (see PDF 07).
Code-driven cost ($20,833.60) is within the declared Ordinance or Law limit ($70,761.00).
Reading the analysis. Coverage A pays for value lost when a code-mandated demolition removes the otherwise-undamaged portion of the
structure. Coverage B pays the cost of that demolition and debris removal. Coverage C — the most common — pays the increased cost of
construction needed to bring the property up to current code. Standard replacement-cost policies do not pay these costs without an
Ordinance or Law endorsement; verify the declarations page before relying on them.

-- 9 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 10 of 18
Code / Scope Support
IRC R905.2.8.5 — Drip edge at eaves and rake edges (Oklahoma amendment)
OKLAHOMA
A drip edge shall be provided at eaves and rake edges of shingle roofs. Adjacent pieces shall overlap a minimum of 2 inches. Drip
edges shall extend a minimum of 0.25 inch below sheathing and extend back on the roof a minimum of 2 inches.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.600993
IRC R905.1.2 — Ice barrier underlayment
OKLAHOMA
In areas where there has been a history of ice forming along the eaves, an ice barrier shall be installed. Many Oklahoma AHJs also
require self-adhering polymer-modified bitumen sheet at valleys and pitch changes per local amendment / manufacturer requirement.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601017
IRC R908.5 — Reinstallation of roof coverings — fastener-holding
OKLAHOMA
Roof coverings shall be installed in compliance with the manufacturer''s instructions. Existing sheathing that does not meet minimum
fastener-holding requirements must be replaced with code-compliant sheathing prior to installation of new roof covering.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601022
IRC R703.4 / R703.8 — Flashing required at roof-to-wall intersections
OKLAHOMA
Approved corrosion-resistant flashing shall be applied at intersections of dissimilar materials and at roof-to-wall intersections. Step
flashing must be integrated behind exterior wall covering, requiring detach & reset of cladding where present.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601028
IRC R806 — Attic ventilation — minimum net free area
OKLAHOMA
Enclosed attic and rafter spaces shall have cross ventilation with a minimum net free ventilating area of 1/150 of the area being vented,
or 1/300 when at least 40% but not more than 50% of required ventilating area is at least 3 ft above the eave/cornice vents. Existing
ventilation that does not meet this ratio must be upgraded as part of the reroofing scope.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601032

-- 10 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 11 of 18
IRC R905.2.6 — Asphalt shingle fastener pattern (6-nail enhanced fastening)
OKLAHOMA
Asphalt shingles shall be fastened in accordance with the manufacturer''s installation instructions, with a minimum of four fasteners per
strip shingle. Six fasteners are required in basic wind zones ≥110 mph (3-sec gust) and on roof slopes greater than the manufacturer''s
standard maximum. Many AHJs have amended this section for tornado/high-wind regions including Oklahoma.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601036
IRC R908 — Reroofing — repair, replacement and recover requirements
OKLAHOMA
Roof recover is not permitted where existing roof or roof covering is water-soaked or has deteriorated to the point that the existing roof
or roof covering is not adequate as a base for additional roofing. Where damaged area exceeds the AHJ threshold, full replacement is
required to obtain a permit. R908.3 governs recover; R908.5 requires deteriorated sheathing be replaced before reinstallation.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601040
IRC R703.10 — Wood siding / fiber-cement nailing pattern
OKLAHOMA
Wood and fiber-cement siding shall be installed in accordance with the manufacturer''s installation instructions and the fastener
schedule of Table R703.10.1 / R703.10.2. Replacement courses must match the original fastening pattern; detach & reset of intact
courses is required to integrate step flashing behind cladding at roof-to-wall intersections.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601043
IRC R905.2.5 — Re-nail roof deck to current fastening pattern when reroofing
OKLAHOMA
Where a roof covering is removed down to the deck (full tear-off), the existing sheathing fasteners must meet current code. AHJs
commonly require re-nailing the deck to the current 4-nail or 6-nail high-wind pattern as a condition of issuing a re-roof permit. Re-nail
labor is separate from new roof-covering installation and not bundled into the shingle install line.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601046
IRC R803.1 — Roof sheathing — minimum thickness and span
OKLAHOMA
Lumber and wood structural panel sheathing shall conform to the minimum thickness for the rafter spacing per Table R803.1. For
typical 24-inch o.c. framing, minimum is 7/16-inch OSB or 1/2-inch CDX plywood. Gaps between panels shall not exceed 1/8 inch.
Sheathing that does not meet minimum thickness, has gaps above 1/8 inch, or no longer holds fasteners adequately must be replaced
before new roof covering is installed.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601049

-- 11 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 12 of 18
IRC R806.2 — Balanced attic ventilation — intake and exhaust
OKLAHOMA
Ventilation openings shall be located to provide cross ventilation. Where the 1/300 ratio is used, at least 40% but not more than 50% of
required ventilating area must be in the upper portion (within 3 ft of ridge) AND a balanced intake must exist at the eaves/soffits. Mixed
exhaust types (ridge + box + turbine) on the same attic short-circuit airflow and violate balanced ventilation; carrier scopes that re-set
existing turtle/box vents instead of installing balanced ridge intake/exhaust may fail final inspection.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601053
ASTM D8257 / D226 — Synthetic underlayment specification
STANDARDS (ASTM)
ASTM D8257 governs synthetic polymer roof underlayment; ASTM D226 governs asphalt-saturated organic felt. Shingle manufacturers
require underlayment conforming to one of these standards as a warranty condition. Synthetic underlayments rated to the shingle
warranty term (typically 30 yr) carry a premium over basic felt and are not interchangeable with the lowest-cost felt at the same line-item
price.
Source: https://www.astm.org/ · Retrieved: 2026-06-03T09:24:28.601058
Mfr Install — Starter Course — Asphalt starter course at eaves and rakes
MANUFACTURER (GAF / OWENS CORNING / CERTAINTEED / ATLAS / TAMKO)
Manufacturer installation instructions require factory-made asphalt starter strip at eaves and rakes for warranty compliance. Field-cut
three-tab starter is not permitted under most laminated shingle warranties.
Source: https://www.gaf.com/en-us/document-library · Retrieved: 2026-06-03T09:24:28.601062
Mfr Install — Hip/Ridge Cap — Manufacturer-matched hip and ridge cap shingles
MANUFACTURER
Hip and ridge cap shingles must be manufacturer-matched to the field shingle. Field-cut three-tab cap voids most laminated-shingle
warranties.
Source: https://www.gaf.com/en-us/document-library · Retrieved: 2026-06-03T09:24:28.601065
Mfr Install — Pipe Boot / Lead Jack — Pipe-jack boot replacement, not D&R
MANUFACTURER (OATEY / PERMA-BOOT / LIFETIME TOOL)
Pipe-jack boots must be REPLACED (not detached & reset) when re-roofing. The EPDM/neoprene collar bonded to the field shingle
cannot be reused once shingles below it are removed. Where the loss involves hail-damaged collars or where the existing collar shows
UV-cracking, a 3-flange lead jack provides a longer service life and meets manufacturer install requirements for a full warranty system.
Source: https://www.oatey.com/professional/roofing · Retrieved: 2026-06-03T09:24:28.601069

-- 12 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 13 of 18
OneClick Code — Address-specific code-requirement data service
MULTI-STATE (US)
OneClick Code provides address-specific reports listing enforceable code line items, permit requirements, and the locally adopted
IRC/IBC edition + amendments. Recommended in PDF 07 (Building Code & Legal Compliance) as the primary code-data lookup.
Integrating the OneClick API enables the agent to retrieve, per loss address, which upgrades are enforced and which are not —
essential evidence against carrier ''code-not-enforced'' denials.
Source: https://www.oneclickcode.com/ · Retrieved: 2026-06-03T09:24:28.601072

-- 13 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 14 of 18
Photo Appendix
No supporting photos attached at submission time. Photos will be provided upon adjuster request or as part of the conditional
documentation packet.

-- 14 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 15 of 18
Photo Needed — Pending Documentation
The following items are listed in Section B (Conditional / Pending Documentation) and require photo evidence before they can
be moved to the Payable Total.
PHOTO NEEDED FOR decking gap ≥ 1/8" close-up with tape measurement
PHOTO NEEDED FOR rotted or delaminated decking panels (post-tear-off)
PHOTO NEEDED FOR attic-ventilation NFA calculation worksheet
PHOTO NEEDED FOR existing soffit intake measurement (per slope)
PHOTO NEEDED FOR DOL-date temporary tarp invoice / receipt
PHOTO NEEDED FOR Jenks / Tulsa County roof permit receipt / application
PHOTO NEEDED FOR hail-strike density per slope (test square photos)
PHOTO NEEDED FOR drip edge missing at eaves and rakes (close-up)
PHOTO NEEDED FOR existing pipe-boot deterioration / collar UV-cracking

-- 15 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 16 of 18
PHOTO NEEDED FOR existing fascia condition at eaves and rakes
PHOTO NEEDED FOR EagleView pitch diagram confirming the steep-charge area
PHOTO NEEDED FOR confirmation of existing gutter style/color/material on each elevation — overview photo
of each gutter run with measurement tape showing profile and confirmed material (aluminum vs steel vs
copper) and finish (mill / painted / Kynar)
PHOTO NEEDED FOR existing gutter color sample / paint chip
PHOTO NEEDED FOR Ridge ventilation — balanced intake/exhaust per IRC R806.2 (replace mixed turtle/box
vents with continuous ridge vent + matching soffit intake) — see line RFG-102 (RFG RVENT).
PHOTO NEEDED FOR Emergency tarp / temporary repair at DOL — see line RFG-103 (RFG TARP).
PHOTO NEEDED FOR Paint fascia / color-match where drip edge installs — see line PNT-101 (PNT FAS).
PHOTO NEEDED FOR Hail-strike test-square density evidence (per slope) — see line RFG-104 (RFG TS).
PHOTO NEEDED FOR Gutter system verification + color match — confirm style/material/finish on each
elevation — see line GTR-101 (GTR VERIFY).
PHOTO NEEDED FOR Aluminum color match upcharge — 5% to 10% premium for non-stock color — see line
GTR-102 (GTR COLOR).
PHOTO NEEDED FOR Gutter detach & reset (or R&R) at eaves where damaged or required for roofing tie-in —
see line GTR-001 (GTR D&R).

-- 16 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 17 of 18
PHOTO NEEDED FOR Interior drywall / paint / texture — repair where storm-related leak occurred — see line
INT-001 (DRY 1/2).

-- 17 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 18 of 18
Final QA Statement
All items listed in Section A (Included in Payable Supplement Total) are supported by at least one of: carrier-scope quantity
mismatch, measurement report, official code citation, manufacturer installation requirement, or field photo. Items lacking
adequate proof at the time of submission have been moved to Section B (Conditional / Pending Documentation) and to the
red PHOTO NEEDED FOR … appendix. They are not included in the requested Additional RCV or Revised RCV.
This packet does not waive any policy term, sublimit, deductible, or coverage decision. Approval, partial approval, denial, or request for
re-inspection remains with the carrier and adjuster of record.
Prepared by Maxx Roofing & Construction LLC
maxxroofing.com · 2026-06-03

-- 18 of 18 --

', 'carrier', 1783849928, 'bc5fcbd5-e674-4523-9d97-509bea219190/a99939c3-8afc-46c0-bed8-4c259e9dcd7d-a4b5363b-8972-4414-a834-6ed364a392bb.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_documents (id, package_id, kind, filename, original_name, mime_type, file_path, ocr_text, side, uploaded_at, storage_path) VALUES ('49ce4e4e-8755-467f-90a8-e610cad148f1', 'bc5fcbd5-e674-4523-9d97-509bea219190', 'contractor_estimate', 'b2ba4ff5-69ef-4a63-a6a1-8a7a08b691b2.pdf', 'SIE_LAU_SUPPLEMENT.pdf', 'application/pdf', 'bc5fcbd5-e674-4523-9d97-509bea219190/49ce4e4e-8755-467f-90a8-e610cad148f1-b2ba4ff5-69ef-4a63-a6a1-8a7a08b691b2.pdf', 'Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 1 of 18
Carrier Country Financial
Claim # 600-1327756
Estimate # SIE_LAU4
Insured Sie Lau
Property 308 E 111th St S, Jenks, OK 74037
Date of Loss 2025-05-21
Date Inspected 2026-04-08
Price List OKTU8X_APR26
MAXX SUPPLEMENT
Approval-Ready. Denial-Resistant.
Carrier Current RCV
$40,559.87
Revised RCV Requested
$52,929.35
Additional RCV Requested
$12,369.48
• Deductible of $7,076.00 previously applied by carrier — not re-applied in this supplement.
• O&P strategy: reconcile_full — three-trade rule: 4 trade(s) detected (threshold ≥3 for GC O&P per PDF 05).
This MAXX SUPPLEMENT is submitted for review and approval. All requested line items are supported by carrier-scope
comparison, measurement reconciliation, code/manufacturer citations, and/or field photo evidence. Unsupported items are
excluded from the payable total and listed in the conditional / photo-needed appendix.

-- 1 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 2 of 18
Cover Letter 2026-06-03
RE Supplement to Claim 600-1327756
Insured Sie Lau
Property 308 E 111th St S, Jenks, OK 74037
Date of Loss 2025-05-21
To the adjuster of record at Country Financial:
Please find attached the MAXX SUPPLEMENT for the above-referenced claim. This packet identifies line items omitted,
under-quantified, or under-priced in the original carrier scope. Every item included in the payable total is supported by at least
one of: carrier-scope comparison, measurement reconciliation, code or manufacturer citation, or field photograph. Items
lacking adequate documentation at the time of submission are listed separately in the Conditional / Photo Needed section and
are NOT included in the requested totals.
Summary of totals:
Carrier Current RCV: $40,559.87
Direct Supplement RCV: $3,547.92
O&P Reconciliation: $8,821.56 (strategy: reconcile_full)
Additional RCV Requested: $12,369.48
Revised RCV Requested: $52,929.35
This supplement adds 4 supported line item(s):
General / Site (GEN) — 1 item(s):
• TAX-001 (TAX RECON) — Sales tax reconciliation — material tax recomputed at Jenks/Tulsa combined 8.517% with per-line
material/labor split [1.00 EA, $286.77].
Roofing (RFG) — 3 item(s):
• OL-001 (RFG DRIP) — Drip edge at eaves and rakes — recover into Coverage B (carrier struck through; required by current code)
[663.03 LF, $1,841.92].
• OL-003 (RFG SHTHRN) — Re-nail roof deck to current AHJ fastening pattern (4/6-nail high-wind) [65.92 SQ, $858.41].
• RFG-101 (RFG PIPELD) — Pipe jack / lead boot — REPLACE (not D&R) — 3-flange lead jack, manufacturer-spec (OKTU8X_APR26
item RFG_PJKL) [10.00 EA, $560.82].
This packet is submitted for review and approval. It does not waive any policy term, sublimit, deductible, or coverage decision.
Approval, partial approval, denial, or request for re-inspection remains with the carrier and adjuster of record. We remain
available to provide additional documentation, answer questions, or schedule a re-inspection at the property.

-- 2 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 3 of 18
Respectfully submitted,
Maxx Roofing & Construction LLC
Approval-Ready. Denial-Resistant.
maxxroofing.com

-- 3 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 4 of 18
Supplement Line Item Detail
A. Included in Payable Supplement Total
# Description Qty Unit Unit Price Tax RCV
OL-001 RFG DRIP — Drip edge at eaves and rakes —
recover into Coverage B (carrier struck through;
required by current code)
IRC R905.2.8.5 (Oklahoma adoption) requires drip edge at
eaves and rake edges of asphalt shingle roofs. Measured
perimeter = 663.03 LF. Carrier acknowledged this line and
struck it through into the Coverage B (code-upgrade) pool
— payable when incurred. Coverage D aggregate limit is
$70,761 with ~$54,304 of headroom available after the
carrier''s current Code Upgrade load.
663.03 LF $2.56 $144.56 $1,841.92
OL-003 RFG SHTHRN — Re-nail roof deck to current AHJ
fastening pattern (4/6-nail high-wind)
IRC R905.2.5 — where roof covering is removed down to
deck, existing deck fasteners must meet current code.
Jenks/Tulsa Co. AHJ commonly requires re-nail to 4- or
6-nail high-wind pattern as a condition of issuing the
re-roof permit. Re-nail labor is separate from new shingle
install and not bundled. Quantity = full roof area 65.92 SQ.
Code-upgrade item payable under Coverage B against the
Ordinance/Law endorsement.
65.92 SQ $12.00 $67.37 $858.41
TAX-001 TAX RECON — Sales tax reconciliation — material
tax recomputed at Jenks/Tulsa combined 8.517%
with per-line material/labor split
Oklahoma sales-tax treatment: MATERIALS are taxable at
the full Jenks combined rate (OK state 4.5% + Tulsa
County 0.367% + Jenks city 3.65% = 8.517%); LABOR,
demolition/tear-off, steep-charge labor, detach-&-reset
labor, and equipment (dumpsters / haul-off) are NOT
taxable. Carrier line base = $39,256.45 with $1,303.42
material tax applied. Per-line material/labor split applied to
the carrier scope — Shingle 60/40, Underlayment 70/30,
Ice & Water 75/25, Drip edge 65/35, Ridge cap 70/30,
Starter 80/20, Gutters 55/45, Pipe-jack flashing 60/40;
tear-off, steep charge, D&R vents/satellite, and dumpsters
scoped at 0% material — yields a taxable material base of
$18,670.72. Correct material tax at 8.517% = $1,590.19.
Carrier applied $1,303.42. Supplement the locked delta of
$286.77. (This line carries its dollar value directly as RCV;
sales tax is not layered on top of a tax line.)
1.00 EA $286.77 $0.00 $286.77

-- 4 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 5 of 18
# Description Qty Unit Unit Price Tax RCV
RFG-101 RFG PIPELD — Pipe jack / lead boot — REPLACE
(not D&R) — 3-flange lead jack, manufacturer-spec
(OKTU8X_APR26 item RFG_PJKL)
Carrier paid ''Flashing - pipe jack'' at $46.82 EA (10 EA =
$468.20) — that selector covers a generic plastic-collar
pipe-boot R&R. GAF Pro-Field Guide for Steep-Slope
Roofing and manufacturer install instructions require
REPLACEMENT (not detach & reset) when re-roofing: the
EPDM collar bonded to the field shingle cannot be reused
once the shingles below it are removed. A 3-flange lead
jack is the defensible spec for service life and warranty
compliance. OKTU8X_APR26 (April 2026 Tulsa pricing
area), item RFG_PJKL, lead-jack midpoint = $98.50 EA →
10 EA = $985.00. Net material-upgrade delta = $985.00 −
$468.20 = $516.80, plus sales tax on the material delta @
8.517% = $44.02. Locked line RCV = $560.82.
10.00 EA $56.08 $44.02 $560.82
B. Conditional / Pending Documentation
# Description Qty Unit Unit Price Tax RCV
OL-002 RFG SHTHCD — Sheathing 1/2" CDX — recover
into Coverage B (payable when incurred;
conditional on tear-off decking inspection)
IRC R803.1 / R905.2.1 — minimum nailable substrate is
7/16" OSB or 1/2" CDX with gaps ≤ 1/8". Carrier struck this
item through into Coverage B (payable when incurred).
Quantity = full roof area; payable for the SF where
post-tear-off inspection documents non-conforming
decking (gaps, rot, delamination, fastener-holding failure).
PHOTO NEEDED FOR decking gap ≥ 1/8" with tape
measurement AND any rotted/delaminated panels.
6,591.82 SF $2.15 $1,207.06 $15,379.47
GEN-101 GEN PERMIT — Building permit — Jenks / Tulsa
County roof re-roof permit
City of Jenks / Tulsa County permit is required for a
complete tear-off and re-roof on a residential property.
Typical permit fee ranges from $100 to $300 depending on
valuation. Final figure pending AHJ fee schedule
confirmation. PHOTO NEEDED FOR permit application /
receipt.
1.00 EA $200.00 $17.03 $217.03
RFG-102 RFG RVENT — Ridge ventilation — balanced
intake/exhaust per IRC R806.2 (replace mixed
turtle/box vents with continuous ridge vent +
matching soffit intake)
IRC R806.2 requires balanced ventilation with 40-50% of
NFA at the upper portion (within 3 ft of ridge). Carrier
scope re-sets existing turtle vents (6 EA) + box vents (4
EA) without addressing balance. Mixed exhaust
short-circuits airflow. Measured ridge = 214.22 LF
available for a continuous ridge vent system. Quantity
pending attic NFA calculation worksheet. PHOTO
NEEDED FOR attic-ventilation NFA calculation and
existing soffit intake measurement.
214.22 LF $8.50 $155.08 $1,975.95

-- 5 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 6 of 18
# Description Qty Unit Unit Price Tax RCV
RFG-103 RFG TARP — Emergency tarp / temporary repair at
DOL
DOL 5/21/2025 — if the insured incurred emergency tarp
or temporary-repair cost between DOL and adjuster
inspection, the cost is payable as mitigation under the
policy''s duties-after-loss clause. PHOTO NEEDED FOR
DOL-date temporary tarp invoice / receipt.
0.00 HR $0.00 $0.00 $0.00
PNT-101 PNT FAS — Paint fascia / color-match where drip
edge installs
Where new drip edge is installed at eaves and rakes,
painted fascia is disturbed and requires touch-up or full-run
paint to match. Quantity pending tear-off photos showing
fascia condition. PHOTO NEEDED FOR existing fascia
condition at eaves and rakes.
0.00 LF $0.00 $0.00 $0.00
RFG-104 RFG TS — Hail-strike test-square density evidence
(per slope)
Hail-strike density photos with 10x10 test squares per
slope establish the extent of impact damage and support
full-replacement scope. PHOTO NEEDED FOR hail-strike
density per slope (test square photos on each elevation).
0.00 EA $0.00 $0.00 $0.00
RFG-105 RFG SHGSTP — Steep charge true-up —
additional area at 10/12+ pitch (+8.71 SQ)
Carrier applied the 10/12-12/12 steep charge to 57.21 SQ;
total roof area is 65.92 SQ. If the EagleView pitch diagram
shows the full roof at 10/12+, supplement the delta of 8.71
SQ at the same unit price. PHOTO NEEDED FOR
EagleView pitch diagram confirming the steep area.
8.71 SQ $60.01 $44.52 $567.21
GTR-101 GTR VERIFY — Gutter system verification + color
match — confirm style/material/finish on each
elevation
Carrier scoped two gutter systems — 5" aluminum K-style
(294.30 LF) and 6" half-round aluminum (179.67 LF).
Confirm the existing profile, material, and finish on every
elevation so the replacement matches
like-kind-and-quality. PHOTO NEEDED FOR confirmation
of existing gutter style/color/material on each elevation —
overview photo of each gutter run with measurement tape
showing profile and confirmed material (aluminum vs steel
vs copper) and finish (mill / painted / Kynar).
0.00 EA $0.00 $0.00 $0.00
GTR-102 GTR COLOR — Aluminum color match upcharge
— 5% to 10% premium for non-stock color
Where the existing gutter finish is a non-stock /
special-order color, aluminum coil and downspout carry a
5%–10% premium over stock-color pricing. Quantity =
combined gutter run; price pending special-order
confirmation. PRICE PENDING — verify against current
ABC Supply / Beacon special-order pricing. PHOTO
NEEDED FOR existing gutter color sample / paint chip.
0.00 LF $0.00 $0.00 $0.00
GTR-001 GTR D&R — Gutter detach & reset (or R&R) at
eaves where damaged or required for roofing tie-in
Pending elevation photos and LF measurement.
0.00 LF $0.00 $0.00 $0.00

-- 6 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 7 of 18
# Description Qty Unit Unit Price Tax RCV
INT-001 DRY 1/2 — Interior drywall / paint / texture — repair
where storm-related leak occurred
Conditional pending interior moisture documentation,
photos, and room measurements.
0.00 SF $0.00 $0.00 $0.00
GEN-002 GEN ENVCTL — Environmental controls —
zip-wall dust barrier / negative air / air scrubber
Required when interior repairs follow roof leak or tear-off
debris exposure. Verify scope of interior work before
quantifying days.
0.00 DAY $0.00 $0.00 $0.00
GEN-003 FCP MASK — Floor / surface protection — RAM
board or plastic in work areas
Required to protect undamaged finished surfaces during
interior repairs and material movement. Quantify by SF of
protected path/area.
0.00 SF $0.00 $0.00 $0.00
GEN-004 GEN DR — Detach & reset non-damaged fixtures
(toilets, sinks, light fixtures, outlet covers, cabinets)
Non-damaged fixtures must be detached and reset to
access damaged surfaces. Quantify each fixture present in
affected rooms.
0.00 EA $0.00 $0.00 $0.00
GEN-005 GEN PROJM — Project supervision / job-related
overhead (site management, monitoring logs)
Job-related overhead per Xactimate guidance — separate
line items for project managers and on-site supervision.
Not included in GC O&P markup or unit prices.
0.00 DAY $0.00 $0.00 $0.00
DMO-002 DMO DUMPF — Dump fees / disposal — not
bundled into removal line items
Verify carrier scope explicitly excludes dump/disposal fees.
Apply local landfill rates for 65.92 SQ of tear-off +
code-driven add-ons.
0.00 EA $0.00 $0.00 $0.00
FRM-001 FRM HURCL — Hurricane / wind clip installation at
rafter-to-top-plate
Conditional — verify AHJ amendment requires hurricane
clips when reroofing or when more than 50% of roof
framing is exposed.
0.00 EA $0.00 $0.00 $0.00
RFG-013 RFG ENHF — Enhanced fastening — 6-nail pattern
per IRC R905.2.6 (+65.92 SQ)
IRC R905.2.6 / Table R905.2.6.1 mandates 6 fasteners
per shingle in basic wind zones ≥110 mph (3-sec gust) and
on roofs with >4:12 pitch in many AHJs. Verify wind-speed
map for property address. Measured roof = 65.92 SQ.
65.92 SQ $0.00 $0.00 $0.00
GEN-006 GEN ORDLAW — Ordinance / Law
(Code-Upgrade) coverage review — Coverages A,
B, C
Verify policy declarations page for Ordinance or Law
endorsement and its limit. If code-driven items in this
supplement exceed the limit, flag in cover letter and advise
insured of potential out-of-pocket. See Ordinance/Law
page for analysis.
0.00 EA $0.00 $0.00 $0.00

-- 7 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 8 of 18
Recap — Tax, O&P, and Trade Summary
Totals Breakdown
Direct Supplement (before tax) $3,335.99
Sales Tax on Supplement $255.95
Direct Supplement RCV $3,547.92
O&P Base $44,107.79
Overhead (10%) $4,410.78
Profit (10%) $4,410.78
Carrier-Paid O&P (subtracted) $0.00
O&P Reconciliation $8,821.56
Additional RCV Requested $12,369.48
Revised RCV Requested $52,929.35
Trade Summary
Trade RCV Added
GEN $286.77
RFG $3,261.15
Methodology — Three-Trade Rule. Per PDF 05
(O&P Guidelines): a general contractor''s coordination
is reasonably necessary, and 10/10 GC O&P is
warranted, when three or more distinct trades are
involved on the job. Xactimate unit prices include
subcontractor overhead but EXCLUDE GC O&P; GC
O&P is added at the estimate level.
Math reconciliation: revised RCV = carrier current RCV + direct supplement RCV + O&P reconciliation. Deductible reported but not
re-applied. Carrier-paid O&P subtracted to avoid double-counting.
How this O&P math defends against denial. Three denial themes are anticipated and addressed in this packet: (1) "Xactimate already
includes O&P" — Xactware methodology excludes GC O&P from unit prices and requires it to be added at the estimate level; (2) "You''re not
acting as a GC" — supervision, scheduling, and insurance overhead exist regardless of subcontracting structure; (3) "O&P is only for large
jobs" — industry standard ties O&P to the three-trade threshold, not a dollar threshold.

-- 8 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 9 of 18
Ordinance / Law (Code-Upgrade) Coverage Analysis
Coverage Breakdown
Coverage A — Loss to undamaged portion $0.00
Coverage B — Demolition / debris removal (undamaged) $0.00
Coverage C — Increased cost of construction $20,833.60
Total code-driven RCV $20,833.60
Endorsement limit on file $70,761.00
Overage (out-of-pocket exposure) $0.00
Within limit? Yes
Code-Driven Line Items
• OL-001 — RFG DRIP — Drip edge at eaves and rakes —
recover into Coverage B (carrier struck through; required by
current code) ($1,841.92)
• OL-003 — RFG SHTHRN — Re-nail roof deck to current
AHJ fastening pattern (4/6-nail high-wind) ($858.41)
• RFG-101 — RFG PIPELD — Pipe jack / lead boot —
REPLACE (not D&R) — 3-flange lead jack,
manufacturer-spec (OKTU8X_APR26 item RFG_PJKL)
($560.82)
• OL-002 — RFG SHTHCD — Sheathing 1/2" CDX —
recover into Coverage B (payable when incurred; conditional
on tear-off decking inspection) ($15,379.47)
• GEN-101 — GEN PERMIT — Building permit — Jenks /
Tulsa County roof re-roof permit ($217.03)
• RFG-102 — RFG RVENT — Ridge ventilation — balanced
intake/exhaust per IRC R806.2 (replace mixed turtle/box
vents with continuous ridge vent + matching soffit intake)
($1,975.95)
• FRM-001 — FRM HURCL — Hurricane / wind clip
installation at rafter-to-top-plate ($0.00)
• RFG-013 — RFG ENHF — Enhanced fastening — 6-nail
pattern per IRC R905.2.6 (+65.92 SQ) ($0.00)
• GEN-006 — GEN ORDLAW — Ordinance / Law
(Code-Upgrade) coverage review — Coverages A, B, C
($0.00)
Endorsement Status: WITHIN LIMIT
Partial tear-off paid by carrier with code-driven full-replacement triggers in this supplement. If the AHJ enforces a damage-percentage rule,
demolition of the otherwise undamaged remainder belongs in Coverage B (see PDF 07).
Code-driven cost ($20,833.60) is within the declared Ordinance or Law limit ($70,761.00).
Reading the analysis. Coverage A pays for value lost when a code-mandated demolition removes the otherwise-undamaged portion of the
structure. Coverage B pays the cost of that demolition and debris removal. Coverage C — the most common — pays the increased cost of
construction needed to bring the property up to current code. Standard replacement-cost policies do not pay these costs without an
Ordinance or Law endorsement; verify the declarations page before relying on them.

-- 9 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 10 of 18
Code / Scope Support
IRC R905.2.8.5 — Drip edge at eaves and rake edges (Oklahoma amendment)
OKLAHOMA
A drip edge shall be provided at eaves and rake edges of shingle roofs. Adjacent pieces shall overlap a minimum of 2 inches. Drip
edges shall extend a minimum of 0.25 inch below sheathing and extend back on the roof a minimum of 2 inches.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.600993
IRC R905.1.2 — Ice barrier underlayment
OKLAHOMA
In areas where there has been a history of ice forming along the eaves, an ice barrier shall be installed. Many Oklahoma AHJs also
require self-adhering polymer-modified bitumen sheet at valleys and pitch changes per local amendment / manufacturer requirement.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601017
IRC R908.5 — Reinstallation of roof coverings — fastener-holding
OKLAHOMA
Roof coverings shall be installed in compliance with the manufacturer''s instructions. Existing sheathing that does not meet minimum
fastener-holding requirements must be replaced with code-compliant sheathing prior to installation of new roof covering.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601022
IRC R703.4 / R703.8 — Flashing required at roof-to-wall intersections
OKLAHOMA
Approved corrosion-resistant flashing shall be applied at intersections of dissimilar materials and at roof-to-wall intersections. Step
flashing must be integrated behind exterior wall covering, requiring detach & reset of cladding where present.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601028
IRC R806 — Attic ventilation — minimum net free area
OKLAHOMA
Enclosed attic and rafter spaces shall have cross ventilation with a minimum net free ventilating area of 1/150 of the area being vented,
or 1/300 when at least 40% but not more than 50% of required ventilating area is at least 3 ft above the eave/cornice vents. Existing
ventilation that does not meet this ratio must be upgraded as part of the reroofing scope.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601032

-- 10 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 11 of 18
IRC R905.2.6 — Asphalt shingle fastener pattern (6-nail enhanced fastening)
OKLAHOMA
Asphalt shingles shall be fastened in accordance with the manufacturer''s installation instructions, with a minimum of four fasteners per
strip shingle. Six fasteners are required in basic wind zones ≥110 mph (3-sec gust) and on roof slopes greater than the manufacturer''s
standard maximum. Many AHJs have amended this section for tornado/high-wind regions including Oklahoma.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601036
IRC R908 — Reroofing — repair, replacement and recover requirements
OKLAHOMA
Roof recover is not permitted where existing roof or roof covering is water-soaked or has deteriorated to the point that the existing roof
or roof covering is not adequate as a base for additional roofing. Where damaged area exceeds the AHJ threshold, full replacement is
required to obtain a permit. R908.3 governs recover; R908.5 requires deteriorated sheathing be replaced before reinstallation.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601040
IRC R703.10 — Wood siding / fiber-cement nailing pattern
OKLAHOMA
Wood and fiber-cement siding shall be installed in accordance with the manufacturer''s installation instructions and the fastener
schedule of Table R703.10.1 / R703.10.2. Replacement courses must match the original fastening pattern; detach & reset of intact
courses is required to integrate step flashing behind cladding at roof-to-wall intersections.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601043
IRC R905.2.5 — Re-nail roof deck to current fastening pattern when reroofing
OKLAHOMA
Where a roof covering is removed down to the deck (full tear-off), the existing sheathing fasteners must meet current code. AHJs
commonly require re-nailing the deck to the current 4-nail or 6-nail high-wind pattern as a condition of issuing a re-roof permit. Re-nail
labor is separate from new roof-covering installation and not bundled into the shingle install line.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601046
IRC R803.1 — Roof sheathing — minimum thickness and span
OKLAHOMA
Lumber and wood structural panel sheathing shall conform to the minimum thickness for the rafter spacing per Table R803.1. For
typical 24-inch o.c. framing, minimum is 7/16-inch OSB or 1/2-inch CDX plywood. Gaps between panels shall not exceed 1/8 inch.
Sheathing that does not meet minimum thickness, has gaps above 1/8 inch, or no longer holds fasteners adequately must be replaced
before new roof covering is installed.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601049

-- 11 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 12 of 18
IRC R806.2 — Balanced attic ventilation — intake and exhaust
OKLAHOMA
Ventilation openings shall be located to provide cross ventilation. Where the 1/300 ratio is used, at least 40% but not more than 50% of
required ventilating area must be in the upper portion (within 3 ft of ridge) AND a balanced intake must exist at the eaves/soffits. Mixed
exhaust types (ridge + box + turbine) on the same attic short-circuit airflow and violate balanced ventilation; carrier scopes that re-set
existing turtle/box vents instead of installing balanced ridge intake/exhaust may fail final inspection.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601053
ASTM D8257 / D226 — Synthetic underlayment specification
STANDARDS (ASTM)
ASTM D8257 governs synthetic polymer roof underlayment; ASTM D226 governs asphalt-saturated organic felt. Shingle manufacturers
require underlayment conforming to one of these standards as a warranty condition. Synthetic underlayments rated to the shingle
warranty term (typically 30 yr) carry a premium over basic felt and are not interchangeable with the lowest-cost felt at the same line-item
price.
Source: https://www.astm.org/ · Retrieved: 2026-06-03T09:24:28.601058
Mfr Install — Starter Course — Asphalt starter course at eaves and rakes
MANUFACTURER (GAF / OWENS CORNING / CERTAINTEED / ATLAS / TAMKO)
Manufacturer installation instructions require factory-made asphalt starter strip at eaves and rakes for warranty compliance. Field-cut
three-tab starter is not permitted under most laminated shingle warranties.
Source: https://www.gaf.com/en-us/document-library · Retrieved: 2026-06-03T09:24:28.601062
Mfr Install — Hip/Ridge Cap — Manufacturer-matched hip and ridge cap shingles
MANUFACTURER
Hip and ridge cap shingles must be manufacturer-matched to the field shingle. Field-cut three-tab cap voids most laminated-shingle
warranties.
Source: https://www.gaf.com/en-us/document-library · Retrieved: 2026-06-03T09:24:28.601065
Mfr Install — Pipe Boot / Lead Jack — Pipe-jack boot replacement, not D&R
MANUFACTURER (OATEY / PERMA-BOOT / LIFETIME TOOL)
Pipe-jack boots must be REPLACED (not detached & reset) when re-roofing. The EPDM/neoprene collar bonded to the field shingle
cannot be reused once shingles below it are removed. Where the loss involves hail-damaged collars or where the existing collar shows
UV-cracking, a 3-flange lead jack provides a longer service life and meets manufacturer install requirements for a full warranty system.
Source: https://www.oatey.com/professional/roofing · Retrieved: 2026-06-03T09:24:28.601069

-- 12 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 13 of 18
OneClick Code — Address-specific code-requirement data service
MULTI-STATE (US)
OneClick Code provides address-specific reports listing enforceable code line items, permit requirements, and the locally adopted
IRC/IBC edition + amendments. Recommended in PDF 07 (Building Code & Legal Compliance) as the primary code-data lookup.
Integrating the OneClick API enables the agent to retrieve, per loss address, which upgrades are enforced and which are not —
essential evidence against carrier ''code-not-enforced'' denials.
Source: https://www.oneclickcode.com/ · Retrieved: 2026-06-03T09:24:28.601072

-- 13 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 14 of 18
Photo Appendix
No supporting photos attached at submission time. Photos will be provided upon adjuster request or as part of the conditional
documentation packet.

-- 14 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 15 of 18
Photo Needed — Pending Documentation
The following items are listed in Section B (Conditional / Pending Documentation) and require photo evidence before they can
be moved to the Payable Total.
PHOTO NEEDED FOR decking gap ≥ 1/8" close-up with tape measurement
PHOTO NEEDED FOR rotted or delaminated decking panels (post-tear-off)
PHOTO NEEDED FOR attic-ventilation NFA calculation worksheet
PHOTO NEEDED FOR existing soffit intake measurement (per slope)
PHOTO NEEDED FOR DOL-date temporary tarp invoice / receipt
PHOTO NEEDED FOR Jenks / Tulsa County roof permit receipt / application
PHOTO NEEDED FOR hail-strike density per slope (test square photos)
PHOTO NEEDED FOR drip edge missing at eaves and rakes (close-up)
PHOTO NEEDED FOR existing pipe-boot deterioration / collar UV-cracking

-- 15 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 16 of 18
PHOTO NEEDED FOR existing fascia condition at eaves and rakes
PHOTO NEEDED FOR EagleView pitch diagram confirming the steep-charge area
PHOTO NEEDED FOR confirmation of existing gutter style/color/material on each elevation — overview photo
of each gutter run with measurement tape showing profile and confirmed material (aluminum vs steel vs
copper) and finish (mill / painted / Kynar)
PHOTO NEEDED FOR existing gutter color sample / paint chip
PHOTO NEEDED FOR Ridge ventilation — balanced intake/exhaust per IRC R806.2 (replace mixed turtle/box
vents with continuous ridge vent + matching soffit intake) — see line RFG-102 (RFG RVENT).
PHOTO NEEDED FOR Emergency tarp / temporary repair at DOL — see line RFG-103 (RFG TARP).
PHOTO NEEDED FOR Paint fascia / color-match where drip edge installs — see line PNT-101 (PNT FAS).
PHOTO NEEDED FOR Hail-strike test-square density evidence (per slope) — see line RFG-104 (RFG TS).
PHOTO NEEDED FOR Gutter system verification + color match — confirm style/material/finish on each
elevation — see line GTR-101 (GTR VERIFY).
PHOTO NEEDED FOR Aluminum color match upcharge — 5% to 10% premium for non-stock color — see line
GTR-102 (GTR COLOR).
PHOTO NEEDED FOR Gutter detach & reset (or R&R) at eaves where damaged or required for roofing tie-in —
see line GTR-001 (GTR D&R).

-- 16 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 17 of 18
PHOTO NEEDED FOR Interior drywall / paint / texture — repair where storm-related leak occurred — see line
INT-001 (DRY 1/2).

-- 17 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 18 of 18
Final QA Statement
All items listed in Section A (Included in Payable Supplement Total) are supported by at least one of: carrier-scope quantity
mismatch, measurement report, official code citation, manufacturer installation requirement, or field photo. Items lacking
adequate proof at the time of submission have been moved to Section B (Conditional / Pending Documentation) and to the
red PHOTO NEEDED FOR … appendix. They are not included in the requested Additional RCV or Revised RCV.
This packet does not waive any policy term, sublimit, deductible, or coverage decision. Approval, partial approval, denial, or request for
re-inspection remains with the carrier and adjuster of record.
Prepared by Maxx Roofing & Construction LLC
maxxroofing.com · 2026-06-03

-- 18 of 18 --

', 'contractor', 1783849934, 'bc5fcbd5-e674-4523-9d97-509bea219190/49ce4e4e-8755-467f-90a8-e610cad148f1-b2ba4ff5-69ef-4a63-a6a1-8a7a08b691b2.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_documents (id, package_id, kind, filename, original_name, mime_type, file_path, ocr_text, side, uploaded_at, storage_path) VALUES ('24f445b7-f328-40f3-b07b-161fabaf10a1', 'bc5fcbd5-e674-4523-9d97-509bea219190', 'denial_letter', '8555114d-adf0-4459-b7ba-9adce5262429.pdf', 'SIE_LAU_SUPPLEMENT.pdf', 'application/pdf', 'bc5fcbd5-e674-4523-9d97-509bea219190/24f445b7-f328-40f3-b07b-161fabaf10a1-8555114d-adf0-4459-b7ba-9adce5262429.pdf', 'Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 1 of 18
Carrier Country Financial
Claim # 600-1327756
Estimate # SIE_LAU4
Insured Sie Lau
Property 308 E 111th St S, Jenks, OK 74037
Date of Loss 2025-05-21
Date Inspected 2026-04-08
Price List OKTU8X_APR26
MAXX SUPPLEMENT
Approval-Ready. Denial-Resistant.
Carrier Current RCV
$40,559.87
Revised RCV Requested
$52,929.35
Additional RCV Requested
$12,369.48
• Deductible of $7,076.00 previously applied by carrier — not re-applied in this supplement.
• O&P strategy: reconcile_full — three-trade rule: 4 trade(s) detected (threshold ≥3 for GC O&P per PDF 05).
This MAXX SUPPLEMENT is submitted for review and approval. All requested line items are supported by carrier-scope
comparison, measurement reconciliation, code/manufacturer citations, and/or field photo evidence. Unsupported items are
excluded from the payable total and listed in the conditional / photo-needed appendix.

-- 1 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 2 of 18
Cover Letter 2026-06-03
RE Supplement to Claim 600-1327756
Insured Sie Lau
Property 308 E 111th St S, Jenks, OK 74037
Date of Loss 2025-05-21
To the adjuster of record at Country Financial:
Please find attached the MAXX SUPPLEMENT for the above-referenced claim. This packet identifies line items omitted,
under-quantified, or under-priced in the original carrier scope. Every item included in the payable total is supported by at least
one of: carrier-scope comparison, measurement reconciliation, code or manufacturer citation, or field photograph. Items
lacking adequate documentation at the time of submission are listed separately in the Conditional / Photo Needed section and
are NOT included in the requested totals.
Summary of totals:
Carrier Current RCV: $40,559.87
Direct Supplement RCV: $3,547.92
O&P Reconciliation: $8,821.56 (strategy: reconcile_full)
Additional RCV Requested: $12,369.48
Revised RCV Requested: $52,929.35
This supplement adds 4 supported line item(s):
General / Site (GEN) — 1 item(s):
• TAX-001 (TAX RECON) — Sales tax reconciliation — material tax recomputed at Jenks/Tulsa combined 8.517% with per-line
material/labor split [1.00 EA, $286.77].
Roofing (RFG) — 3 item(s):
• OL-001 (RFG DRIP) — Drip edge at eaves and rakes — recover into Coverage B (carrier struck through; required by current code)
[663.03 LF, $1,841.92].
• OL-003 (RFG SHTHRN) — Re-nail roof deck to current AHJ fastening pattern (4/6-nail high-wind) [65.92 SQ, $858.41].
• RFG-101 (RFG PIPELD) — Pipe jack / lead boot — REPLACE (not D&R) — 3-flange lead jack, manufacturer-spec (OKTU8X_APR26
item RFG_PJKL) [10.00 EA, $560.82].
This packet is submitted for review and approval. It does not waive any policy term, sublimit, deductible, or coverage decision.
Approval, partial approval, denial, or request for re-inspection remains with the carrier and adjuster of record. We remain
available to provide additional documentation, answer questions, or schedule a re-inspection at the property.

-- 2 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 3 of 18
Respectfully submitted,
Maxx Roofing & Construction LLC
Approval-Ready. Denial-Resistant.
maxxroofing.com

-- 3 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 4 of 18
Supplement Line Item Detail
A. Included in Payable Supplement Total
# Description Qty Unit Unit Price Tax RCV
OL-001 RFG DRIP — Drip edge at eaves and rakes —
recover into Coverage B (carrier struck through;
required by current code)
IRC R905.2.8.5 (Oklahoma adoption) requires drip edge at
eaves and rake edges of asphalt shingle roofs. Measured
perimeter = 663.03 LF. Carrier acknowledged this line and
struck it through into the Coverage B (code-upgrade) pool
— payable when incurred. Coverage D aggregate limit is
$70,761 with ~$54,304 of headroom available after the
carrier''s current Code Upgrade load.
663.03 LF $2.56 $144.56 $1,841.92
OL-003 RFG SHTHRN — Re-nail roof deck to current AHJ
fastening pattern (4/6-nail high-wind)
IRC R905.2.5 — where roof covering is removed down to
deck, existing deck fasteners must meet current code.
Jenks/Tulsa Co. AHJ commonly requires re-nail to 4- or
6-nail high-wind pattern as a condition of issuing the
re-roof permit. Re-nail labor is separate from new shingle
install and not bundled. Quantity = full roof area 65.92 SQ.
Code-upgrade item payable under Coverage B against the
Ordinance/Law endorsement.
65.92 SQ $12.00 $67.37 $858.41
TAX-001 TAX RECON — Sales tax reconciliation — material
tax recomputed at Jenks/Tulsa combined 8.517%
with per-line material/labor split
Oklahoma sales-tax treatment: MATERIALS are taxable at
the full Jenks combined rate (OK state 4.5% + Tulsa
County 0.367% + Jenks city 3.65% = 8.517%); LABOR,
demolition/tear-off, steep-charge labor, detach-&-reset
labor, and equipment (dumpsters / haul-off) are NOT
taxable. Carrier line base = $39,256.45 with $1,303.42
material tax applied. Per-line material/labor split applied to
the carrier scope — Shingle 60/40, Underlayment 70/30,
Ice & Water 75/25, Drip edge 65/35, Ridge cap 70/30,
Starter 80/20, Gutters 55/45, Pipe-jack flashing 60/40;
tear-off, steep charge, D&R vents/satellite, and dumpsters
scoped at 0% material — yields a taxable material base of
$18,670.72. Correct material tax at 8.517% = $1,590.19.
Carrier applied $1,303.42. Supplement the locked delta of
$286.77. (This line carries its dollar value directly as RCV;
sales tax is not layered on top of a tax line.)
1.00 EA $286.77 $0.00 $286.77

-- 4 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 5 of 18
# Description Qty Unit Unit Price Tax RCV
RFG-101 RFG PIPELD — Pipe jack / lead boot — REPLACE
(not D&R) — 3-flange lead jack, manufacturer-spec
(OKTU8X_APR26 item RFG_PJKL)
Carrier paid ''Flashing - pipe jack'' at $46.82 EA (10 EA =
$468.20) — that selector covers a generic plastic-collar
pipe-boot R&R. GAF Pro-Field Guide for Steep-Slope
Roofing and manufacturer install instructions require
REPLACEMENT (not detach & reset) when re-roofing: the
EPDM collar bonded to the field shingle cannot be reused
once the shingles below it are removed. A 3-flange lead
jack is the defensible spec for service life and warranty
compliance. OKTU8X_APR26 (April 2026 Tulsa pricing
area), item RFG_PJKL, lead-jack midpoint = $98.50 EA →
10 EA = $985.00. Net material-upgrade delta = $985.00 −
$468.20 = $516.80, plus sales tax on the material delta @
8.517% = $44.02. Locked line RCV = $560.82.
10.00 EA $56.08 $44.02 $560.82
B. Conditional / Pending Documentation
# Description Qty Unit Unit Price Tax RCV
OL-002 RFG SHTHCD — Sheathing 1/2" CDX — recover
into Coverage B (payable when incurred;
conditional on tear-off decking inspection)
IRC R803.1 / R905.2.1 — minimum nailable substrate is
7/16" OSB or 1/2" CDX with gaps ≤ 1/8". Carrier struck this
item through into Coverage B (payable when incurred).
Quantity = full roof area; payable for the SF where
post-tear-off inspection documents non-conforming
decking (gaps, rot, delamination, fastener-holding failure).
PHOTO NEEDED FOR decking gap ≥ 1/8" with tape
measurement AND any rotted/delaminated panels.
6,591.82 SF $2.15 $1,207.06 $15,379.47
GEN-101 GEN PERMIT — Building permit — Jenks / Tulsa
County roof re-roof permit
City of Jenks / Tulsa County permit is required for a
complete tear-off and re-roof on a residential property.
Typical permit fee ranges from $100 to $300 depending on
valuation. Final figure pending AHJ fee schedule
confirmation. PHOTO NEEDED FOR permit application /
receipt.
1.00 EA $200.00 $17.03 $217.03
RFG-102 RFG RVENT — Ridge ventilation — balanced
intake/exhaust per IRC R806.2 (replace mixed
turtle/box vents with continuous ridge vent +
matching soffit intake)
IRC R806.2 requires balanced ventilation with 40-50% of
NFA at the upper portion (within 3 ft of ridge). Carrier
scope re-sets existing turtle vents (6 EA) + box vents (4
EA) without addressing balance. Mixed exhaust
short-circuits airflow. Measured ridge = 214.22 LF
available for a continuous ridge vent system. Quantity
pending attic NFA calculation worksheet. PHOTO
NEEDED FOR attic-ventilation NFA calculation and
existing soffit intake measurement.
214.22 LF $8.50 $155.08 $1,975.95

-- 5 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 6 of 18
# Description Qty Unit Unit Price Tax RCV
RFG-103 RFG TARP — Emergency tarp / temporary repair at
DOL
DOL 5/21/2025 — if the insured incurred emergency tarp
or temporary-repair cost between DOL and adjuster
inspection, the cost is payable as mitigation under the
policy''s duties-after-loss clause. PHOTO NEEDED FOR
DOL-date temporary tarp invoice / receipt.
0.00 HR $0.00 $0.00 $0.00
PNT-101 PNT FAS — Paint fascia / color-match where drip
edge installs
Where new drip edge is installed at eaves and rakes,
painted fascia is disturbed and requires touch-up or full-run
paint to match. Quantity pending tear-off photos showing
fascia condition. PHOTO NEEDED FOR existing fascia
condition at eaves and rakes.
0.00 LF $0.00 $0.00 $0.00
RFG-104 RFG TS — Hail-strike test-square density evidence
(per slope)
Hail-strike density photos with 10x10 test squares per
slope establish the extent of impact damage and support
full-replacement scope. PHOTO NEEDED FOR hail-strike
density per slope (test square photos on each elevation).
0.00 EA $0.00 $0.00 $0.00
RFG-105 RFG SHGSTP — Steep charge true-up —
additional area at 10/12+ pitch (+8.71 SQ)
Carrier applied the 10/12-12/12 steep charge to 57.21 SQ;
total roof area is 65.92 SQ. If the EagleView pitch diagram
shows the full roof at 10/12+, supplement the delta of 8.71
SQ at the same unit price. PHOTO NEEDED FOR
EagleView pitch diagram confirming the steep area.
8.71 SQ $60.01 $44.52 $567.21
GTR-101 GTR VERIFY — Gutter system verification + color
match — confirm style/material/finish on each
elevation
Carrier scoped two gutter systems — 5" aluminum K-style
(294.30 LF) and 6" half-round aluminum (179.67 LF).
Confirm the existing profile, material, and finish on every
elevation so the replacement matches
like-kind-and-quality. PHOTO NEEDED FOR confirmation
of existing gutter style/color/material on each elevation —
overview photo of each gutter run with measurement tape
showing profile and confirmed material (aluminum vs steel
vs copper) and finish (mill / painted / Kynar).
0.00 EA $0.00 $0.00 $0.00
GTR-102 GTR COLOR — Aluminum color match upcharge
— 5% to 10% premium for non-stock color
Where the existing gutter finish is a non-stock /
special-order color, aluminum coil and downspout carry a
5%–10% premium over stock-color pricing. Quantity =
combined gutter run; price pending special-order
confirmation. PRICE PENDING — verify against current
ABC Supply / Beacon special-order pricing. PHOTO
NEEDED FOR existing gutter color sample / paint chip.
0.00 LF $0.00 $0.00 $0.00
GTR-001 GTR D&R — Gutter detach & reset (or R&R) at
eaves where damaged or required for roofing tie-in
Pending elevation photos and LF measurement.
0.00 LF $0.00 $0.00 $0.00

-- 6 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 7 of 18
# Description Qty Unit Unit Price Tax RCV
INT-001 DRY 1/2 — Interior drywall / paint / texture — repair
where storm-related leak occurred
Conditional pending interior moisture documentation,
photos, and room measurements.
0.00 SF $0.00 $0.00 $0.00
GEN-002 GEN ENVCTL — Environmental controls —
zip-wall dust barrier / negative air / air scrubber
Required when interior repairs follow roof leak or tear-off
debris exposure. Verify scope of interior work before
quantifying days.
0.00 DAY $0.00 $0.00 $0.00
GEN-003 FCP MASK — Floor / surface protection — RAM
board or plastic in work areas
Required to protect undamaged finished surfaces during
interior repairs and material movement. Quantify by SF of
protected path/area.
0.00 SF $0.00 $0.00 $0.00
GEN-004 GEN DR — Detach & reset non-damaged fixtures
(toilets, sinks, light fixtures, outlet covers, cabinets)
Non-damaged fixtures must be detached and reset to
access damaged surfaces. Quantify each fixture present in
affected rooms.
0.00 EA $0.00 $0.00 $0.00
GEN-005 GEN PROJM — Project supervision / job-related
overhead (site management, monitoring logs)
Job-related overhead per Xactimate guidance — separate
line items for project managers and on-site supervision.
Not included in GC O&P markup or unit prices.
0.00 DAY $0.00 $0.00 $0.00
DMO-002 DMO DUMPF — Dump fees / disposal — not
bundled into removal line items
Verify carrier scope explicitly excludes dump/disposal fees.
Apply local landfill rates for 65.92 SQ of tear-off +
code-driven add-ons.
0.00 EA $0.00 $0.00 $0.00
FRM-001 FRM HURCL — Hurricane / wind clip installation at
rafter-to-top-plate
Conditional — verify AHJ amendment requires hurricane
clips when reroofing or when more than 50% of roof
framing is exposed.
0.00 EA $0.00 $0.00 $0.00
RFG-013 RFG ENHF — Enhanced fastening — 6-nail pattern
per IRC R905.2.6 (+65.92 SQ)
IRC R905.2.6 / Table R905.2.6.1 mandates 6 fasteners
per shingle in basic wind zones ≥110 mph (3-sec gust) and
on roofs with >4:12 pitch in many AHJs. Verify wind-speed
map for property address. Measured roof = 65.92 SQ.
65.92 SQ $0.00 $0.00 $0.00
GEN-006 GEN ORDLAW — Ordinance / Law
(Code-Upgrade) coverage review — Coverages A,
B, C
Verify policy declarations page for Ordinance or Law
endorsement and its limit. If code-driven items in this
supplement exceed the limit, flag in cover letter and advise
insured of potential out-of-pocket. See Ordinance/Law
page for analysis.
0.00 EA $0.00 $0.00 $0.00

-- 7 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 8 of 18
Recap — Tax, O&P, and Trade Summary
Totals Breakdown
Direct Supplement (before tax) $3,335.99
Sales Tax on Supplement $255.95
Direct Supplement RCV $3,547.92
O&P Base $44,107.79
Overhead (10%) $4,410.78
Profit (10%) $4,410.78
Carrier-Paid O&P (subtracted) $0.00
O&P Reconciliation $8,821.56
Additional RCV Requested $12,369.48
Revised RCV Requested $52,929.35
Trade Summary
Trade RCV Added
GEN $286.77
RFG $3,261.15
Methodology — Three-Trade Rule. Per PDF 05
(O&P Guidelines): a general contractor''s coordination
is reasonably necessary, and 10/10 GC O&P is
warranted, when three or more distinct trades are
involved on the job. Xactimate unit prices include
subcontractor overhead but EXCLUDE GC O&P; GC
O&P is added at the estimate level.
Math reconciliation: revised RCV = carrier current RCV + direct supplement RCV + O&P reconciliation. Deductible reported but not
re-applied. Carrier-paid O&P subtracted to avoid double-counting.
How this O&P math defends against denial. Three denial themes are anticipated and addressed in this packet: (1) "Xactimate already
includes O&P" — Xactware methodology excludes GC O&P from unit prices and requires it to be added at the estimate level; (2) "You''re not
acting as a GC" — supervision, scheduling, and insurance overhead exist regardless of subcontracting structure; (3) "O&P is only for large
jobs" — industry standard ties O&P to the three-trade threshold, not a dollar threshold.

-- 8 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 9 of 18
Ordinance / Law (Code-Upgrade) Coverage Analysis
Coverage Breakdown
Coverage A — Loss to undamaged portion $0.00
Coverage B — Demolition / debris removal (undamaged) $0.00
Coverage C — Increased cost of construction $20,833.60
Total code-driven RCV $20,833.60
Endorsement limit on file $70,761.00
Overage (out-of-pocket exposure) $0.00
Within limit? Yes
Code-Driven Line Items
• OL-001 — RFG DRIP — Drip edge at eaves and rakes —
recover into Coverage B (carrier struck through; required by
current code) ($1,841.92)
• OL-003 — RFG SHTHRN — Re-nail roof deck to current
AHJ fastening pattern (4/6-nail high-wind) ($858.41)
• RFG-101 — RFG PIPELD — Pipe jack / lead boot —
REPLACE (not D&R) — 3-flange lead jack,
manufacturer-spec (OKTU8X_APR26 item RFG_PJKL)
($560.82)
• OL-002 — RFG SHTHCD — Sheathing 1/2" CDX —
recover into Coverage B (payable when incurred; conditional
on tear-off decking inspection) ($15,379.47)
• GEN-101 — GEN PERMIT — Building permit — Jenks /
Tulsa County roof re-roof permit ($217.03)
• RFG-102 — RFG RVENT — Ridge ventilation — balanced
intake/exhaust per IRC R806.2 (replace mixed turtle/box
vents with continuous ridge vent + matching soffit intake)
($1,975.95)
• FRM-001 — FRM HURCL — Hurricane / wind clip
installation at rafter-to-top-plate ($0.00)
• RFG-013 — RFG ENHF — Enhanced fastening — 6-nail
pattern per IRC R905.2.6 (+65.92 SQ) ($0.00)
• GEN-006 — GEN ORDLAW — Ordinance / Law
(Code-Upgrade) coverage review — Coverages A, B, C
($0.00)
Endorsement Status: WITHIN LIMIT
Partial tear-off paid by carrier with code-driven full-replacement triggers in this supplement. If the AHJ enforces a damage-percentage rule,
demolition of the otherwise undamaged remainder belongs in Coverage B (see PDF 07).
Code-driven cost ($20,833.60) is within the declared Ordinance or Law limit ($70,761.00).
Reading the analysis. Coverage A pays for value lost when a code-mandated demolition removes the otherwise-undamaged portion of the
structure. Coverage B pays the cost of that demolition and debris removal. Coverage C — the most common — pays the increased cost of
construction needed to bring the property up to current code. Standard replacement-cost policies do not pay these costs without an
Ordinance or Law endorsement; verify the declarations page before relying on them.

-- 9 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 10 of 18
Code / Scope Support
IRC R905.2.8.5 — Drip edge at eaves and rake edges (Oklahoma amendment)
OKLAHOMA
A drip edge shall be provided at eaves and rake edges of shingle roofs. Adjacent pieces shall overlap a minimum of 2 inches. Drip
edges shall extend a minimum of 0.25 inch below sheathing and extend back on the roof a minimum of 2 inches.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.600993
IRC R905.1.2 — Ice barrier underlayment
OKLAHOMA
In areas where there has been a history of ice forming along the eaves, an ice barrier shall be installed. Many Oklahoma AHJs also
require self-adhering polymer-modified bitumen sheet at valleys and pitch changes per local amendment / manufacturer requirement.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601017
IRC R908.5 — Reinstallation of roof coverings — fastener-holding
OKLAHOMA
Roof coverings shall be installed in compliance with the manufacturer''s instructions. Existing sheathing that does not meet minimum
fastener-holding requirements must be replaced with code-compliant sheathing prior to installation of new roof covering.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601022
IRC R703.4 / R703.8 — Flashing required at roof-to-wall intersections
OKLAHOMA
Approved corrosion-resistant flashing shall be applied at intersections of dissimilar materials and at roof-to-wall intersections. Step
flashing must be integrated behind exterior wall covering, requiring detach & reset of cladding where present.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601028
IRC R806 — Attic ventilation — minimum net free area
OKLAHOMA
Enclosed attic and rafter spaces shall have cross ventilation with a minimum net free ventilating area of 1/150 of the area being vented,
or 1/300 when at least 40% but not more than 50% of required ventilating area is at least 3 ft above the eave/cornice vents. Existing
ventilation that does not meet this ratio must be upgraded as part of the reroofing scope.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601032

-- 10 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 11 of 18
IRC R905.2.6 — Asphalt shingle fastener pattern (6-nail enhanced fastening)
OKLAHOMA
Asphalt shingles shall be fastened in accordance with the manufacturer''s installation instructions, with a minimum of four fasteners per
strip shingle. Six fasteners are required in basic wind zones ≥110 mph (3-sec gust) and on roof slopes greater than the manufacturer''s
standard maximum. Many AHJs have amended this section for tornado/high-wind regions including Oklahoma.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601036
IRC R908 — Reroofing — repair, replacement and recover requirements
OKLAHOMA
Roof recover is not permitted where existing roof or roof covering is water-soaked or has deteriorated to the point that the existing roof
or roof covering is not adequate as a base for additional roofing. Where damaged area exceeds the AHJ threshold, full replacement is
required to obtain a permit. R908.3 governs recover; R908.5 requires deteriorated sheathing be replaced before reinstallation.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601040
IRC R703.10 — Wood siding / fiber-cement nailing pattern
OKLAHOMA
Wood and fiber-cement siding shall be installed in accordance with the manufacturer''s installation instructions and the fastener
schedule of Table R703.10.1 / R703.10.2. Replacement courses must match the original fastening pattern; detach & reset of intact
courses is required to integrate step flashing behind cladding at roof-to-wall intersections.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601043
IRC R905.2.5 — Re-nail roof deck to current fastening pattern when reroofing
OKLAHOMA
Where a roof covering is removed down to the deck (full tear-off), the existing sheathing fasteners must meet current code. AHJs
commonly require re-nailing the deck to the current 4-nail or 6-nail high-wind pattern as a condition of issuing a re-roof permit. Re-nail
labor is separate from new roof-covering installation and not bundled into the shingle install line.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601046
IRC R803.1 — Roof sheathing — minimum thickness and span
OKLAHOMA
Lumber and wood structural panel sheathing shall conform to the minimum thickness for the rafter spacing per Table R803.1. For
typical 24-inch o.c. framing, minimum is 7/16-inch OSB or 1/2-inch CDX plywood. Gaps between panels shall not exceed 1/8 inch.
Sheathing that does not meet minimum thickness, has gaps above 1/8 inch, or no longer holds fasteners adequately must be replaced
before new roof covering is installed.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601049

-- 11 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 12 of 18
IRC R806.2 — Balanced attic ventilation — intake and exhaust
OKLAHOMA
Ventilation openings shall be located to provide cross ventilation. Where the 1/300 ratio is used, at least 40% but not more than 50% of
required ventilating area must be in the upper portion (within 3 ft of ridge) AND a balanced intake must exist at the eaves/soffits. Mixed
exhaust types (ridge + box + turbine) on the same attic short-circuit airflow and violate balanced ventilation; carrier scopes that re-set
existing turtle/box vents instead of installing balanced ridge intake/exhaust may fail final inspection.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601053
ASTM D8257 / D226 — Synthetic underlayment specification
STANDARDS (ASTM)
ASTM D8257 governs synthetic polymer roof underlayment; ASTM D226 governs asphalt-saturated organic felt. Shingle manufacturers
require underlayment conforming to one of these standards as a warranty condition. Synthetic underlayments rated to the shingle
warranty term (typically 30 yr) carry a premium over basic felt and are not interchangeable with the lowest-cost felt at the same line-item
price.
Source: https://www.astm.org/ · Retrieved: 2026-06-03T09:24:28.601058
Mfr Install — Starter Course — Asphalt starter course at eaves and rakes
MANUFACTURER (GAF / OWENS CORNING / CERTAINTEED / ATLAS / TAMKO)
Manufacturer installation instructions require factory-made asphalt starter strip at eaves and rakes for warranty compliance. Field-cut
three-tab starter is not permitted under most laminated shingle warranties.
Source: https://www.gaf.com/en-us/document-library · Retrieved: 2026-06-03T09:24:28.601062
Mfr Install — Hip/Ridge Cap — Manufacturer-matched hip and ridge cap shingles
MANUFACTURER
Hip and ridge cap shingles must be manufacturer-matched to the field shingle. Field-cut three-tab cap voids most laminated-shingle
warranties.
Source: https://www.gaf.com/en-us/document-library · Retrieved: 2026-06-03T09:24:28.601065
Mfr Install — Pipe Boot / Lead Jack — Pipe-jack boot replacement, not D&R
MANUFACTURER (OATEY / PERMA-BOOT / LIFETIME TOOL)
Pipe-jack boots must be REPLACED (not detached & reset) when re-roofing. The EPDM/neoprene collar bonded to the field shingle
cannot be reused once shingles below it are removed. Where the loss involves hail-damaged collars or where the existing collar shows
UV-cracking, a 3-flange lead jack provides a longer service life and meets manufacturer install requirements for a full warranty system.
Source: https://www.oatey.com/professional/roofing · Retrieved: 2026-06-03T09:24:28.601069

-- 12 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 13 of 18
OneClick Code — Address-specific code-requirement data service
MULTI-STATE (US)
OneClick Code provides address-specific reports listing enforceable code line items, permit requirements, and the locally adopted
IRC/IBC edition + amendments. Recommended in PDF 07 (Building Code & Legal Compliance) as the primary code-data lookup.
Integrating the OneClick API enables the agent to retrieve, per loss address, which upgrades are enforced and which are not —
essential evidence against carrier ''code-not-enforced'' denials.
Source: https://www.oneclickcode.com/ · Retrieved: 2026-06-03T09:24:28.601072

-- 13 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 14 of 18
Photo Appendix
No supporting photos attached at submission time. Photos will be provided upon adjuster request or as part of the conditional
documentation packet.

-- 14 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 15 of 18
Photo Needed — Pending Documentation
The following items are listed in Section B (Conditional / Pending Documentation) and require photo evidence before they can
be moved to the Payable Total.
PHOTO NEEDED FOR decking gap ≥ 1/8" close-up with tape measurement
PHOTO NEEDED FOR rotted or delaminated decking panels (post-tear-off)
PHOTO NEEDED FOR attic-ventilation NFA calculation worksheet
PHOTO NEEDED FOR existing soffit intake measurement (per slope)
PHOTO NEEDED FOR DOL-date temporary tarp invoice / receipt
PHOTO NEEDED FOR Jenks / Tulsa County roof permit receipt / application
PHOTO NEEDED FOR hail-strike density per slope (test square photos)
PHOTO NEEDED FOR drip edge missing at eaves and rakes (close-up)
PHOTO NEEDED FOR existing pipe-boot deterioration / collar UV-cracking

-- 15 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 16 of 18
PHOTO NEEDED FOR existing fascia condition at eaves and rakes
PHOTO NEEDED FOR EagleView pitch diagram confirming the steep-charge area
PHOTO NEEDED FOR confirmation of existing gutter style/color/material on each elevation — overview photo
of each gutter run with measurement tape showing profile and confirmed material (aluminum vs steel vs
copper) and finish (mill / painted / Kynar)
PHOTO NEEDED FOR existing gutter color sample / paint chip
PHOTO NEEDED FOR Ridge ventilation — balanced intake/exhaust per IRC R806.2 (replace mixed turtle/box
vents with continuous ridge vent + matching soffit intake) — see line RFG-102 (RFG RVENT).
PHOTO NEEDED FOR Emergency tarp / temporary repair at DOL — see line RFG-103 (RFG TARP).
PHOTO NEEDED FOR Paint fascia / color-match where drip edge installs — see line PNT-101 (PNT FAS).
PHOTO NEEDED FOR Hail-strike test-square density evidence (per slope) — see line RFG-104 (RFG TS).
PHOTO NEEDED FOR Gutter system verification + color match — confirm style/material/finish on each
elevation — see line GTR-101 (GTR VERIFY).
PHOTO NEEDED FOR Aluminum color match upcharge — 5% to 10% premium for non-stock color — see line
GTR-102 (GTR COLOR).
PHOTO NEEDED FOR Gutter detach & reset (or R&R) at eaves where damaged or required for roofing tie-in —
see line GTR-001 (GTR D&R).

-- 16 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 17 of 18
PHOTO NEEDED FOR Interior drywall / paint / texture — repair where storm-related leak occurred — see line
INT-001 (DRY 1/2).

-- 17 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 18 of 18
Final QA Statement
All items listed in Section A (Included in Payable Supplement Total) are supported by at least one of: carrier-scope quantity
mismatch, measurement report, official code citation, manufacturer installation requirement, or field photo. Items lacking
adequate proof at the time of submission have been moved to Section B (Conditional / Pending Documentation) and to the
red PHOTO NEEDED FOR … appendix. They are not included in the requested Additional RCV or Revised RCV.
This packet does not waive any policy term, sublimit, deductible, or coverage decision. Approval, partial approval, denial, or request for
re-inspection remains with the carrier and adjuster of record.
Prepared by Maxx Roofing & Construction LLC
maxxroofing.com · 2026-06-03

-- 18 of 18 --

', 'carrier', 1783850014, 'bc5fcbd5-e674-4523-9d97-509bea219190/24f445b7-f328-40f3-b07b-161fabaf10a1-8555114d-adf0-4459-b7ba-9adce5262429.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_documents (id, package_id, kind, filename, original_name, mime_type, file_path, ocr_text, side, uploaded_at, storage_path) VALUES ('d076e325-a152-4aa5-9f5b-91bc22678e79', 'bc5fcbd5-e674-4523-9d97-509bea219190', 'contractor_estimate', 'f1e01f71-da20-4840-844f-5a8a8db2ee6f.pdf', 'SIE_LAU_SUPPLEMENT.pdf', 'application/pdf', 'bc5fcbd5-e674-4523-9d97-509bea219190/d076e325-a152-4aa5-9f5b-91bc22678e79-f1e01f71-da20-4840-844f-5a8a8db2ee6f.pdf', 'Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 1 of 18
Carrier Country Financial
Claim # 600-1327756
Estimate # SIE_LAU4
Insured Sie Lau
Property 308 E 111th St S, Jenks, OK 74037
Date of Loss 2025-05-21
Date Inspected 2026-04-08
Price List OKTU8X_APR26
MAXX SUPPLEMENT
Approval-Ready. Denial-Resistant.
Carrier Current RCV
$40,559.87
Revised RCV Requested
$52,929.35
Additional RCV Requested
$12,369.48
• Deductible of $7,076.00 previously applied by carrier — not re-applied in this supplement.
• O&P strategy: reconcile_full — three-trade rule: 4 trade(s) detected (threshold ≥3 for GC O&P per PDF 05).
This MAXX SUPPLEMENT is submitted for review and approval. All requested line items are supported by carrier-scope
comparison, measurement reconciliation, code/manufacturer citations, and/or field photo evidence. Unsupported items are
excluded from the payable total and listed in the conditional / photo-needed appendix.

-- 1 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 2 of 18
Cover Letter 2026-06-03
RE Supplement to Claim 600-1327756
Insured Sie Lau
Property 308 E 111th St S, Jenks, OK 74037
Date of Loss 2025-05-21
To the adjuster of record at Country Financial:
Please find attached the MAXX SUPPLEMENT for the above-referenced claim. This packet identifies line items omitted,
under-quantified, or under-priced in the original carrier scope. Every item included in the payable total is supported by at least
one of: carrier-scope comparison, measurement reconciliation, code or manufacturer citation, or field photograph. Items
lacking adequate documentation at the time of submission are listed separately in the Conditional / Photo Needed section and
are NOT included in the requested totals.
Summary of totals:
Carrier Current RCV: $40,559.87
Direct Supplement RCV: $3,547.92
O&P Reconciliation: $8,821.56 (strategy: reconcile_full)
Additional RCV Requested: $12,369.48
Revised RCV Requested: $52,929.35
This supplement adds 4 supported line item(s):
General / Site (GEN) — 1 item(s):
• TAX-001 (TAX RECON) — Sales tax reconciliation — material tax recomputed at Jenks/Tulsa combined 8.517% with per-line
material/labor split [1.00 EA, $286.77].
Roofing (RFG) — 3 item(s):
• OL-001 (RFG DRIP) — Drip edge at eaves and rakes — recover into Coverage B (carrier struck through; required by current code)
[663.03 LF, $1,841.92].
• OL-003 (RFG SHTHRN) — Re-nail roof deck to current AHJ fastening pattern (4/6-nail high-wind) [65.92 SQ, $858.41].
• RFG-101 (RFG PIPELD) — Pipe jack / lead boot — REPLACE (not D&R) — 3-flange lead jack, manufacturer-spec (OKTU8X_APR26
item RFG_PJKL) [10.00 EA, $560.82].
This packet is submitted for review and approval. It does not waive any policy term, sublimit, deductible, or coverage decision.
Approval, partial approval, denial, or request for re-inspection remains with the carrier and adjuster of record. We remain
available to provide additional documentation, answer questions, or schedule a re-inspection at the property.

-- 2 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 3 of 18
Respectfully submitted,
Maxx Roofing & Construction LLC
Approval-Ready. Denial-Resistant.
maxxroofing.com

-- 3 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 4 of 18
Supplement Line Item Detail
A. Included in Payable Supplement Total
# Description Qty Unit Unit Price Tax RCV
OL-001 RFG DRIP — Drip edge at eaves and rakes —
recover into Coverage B (carrier struck through;
required by current code)
IRC R905.2.8.5 (Oklahoma adoption) requires drip edge at
eaves and rake edges of asphalt shingle roofs. Measured
perimeter = 663.03 LF. Carrier acknowledged this line and
struck it through into the Coverage B (code-upgrade) pool
— payable when incurred. Coverage D aggregate limit is
$70,761 with ~$54,304 of headroom available after the
carrier''s current Code Upgrade load.
663.03 LF $2.56 $144.56 $1,841.92
OL-003 RFG SHTHRN — Re-nail roof deck to current AHJ
fastening pattern (4/6-nail high-wind)
IRC R905.2.5 — where roof covering is removed down to
deck, existing deck fasteners must meet current code.
Jenks/Tulsa Co. AHJ commonly requires re-nail to 4- or
6-nail high-wind pattern as a condition of issuing the
re-roof permit. Re-nail labor is separate from new shingle
install and not bundled. Quantity = full roof area 65.92 SQ.
Code-upgrade item payable under Coverage B against the
Ordinance/Law endorsement.
65.92 SQ $12.00 $67.37 $858.41
TAX-001 TAX RECON — Sales tax reconciliation — material
tax recomputed at Jenks/Tulsa combined 8.517%
with per-line material/labor split
Oklahoma sales-tax treatment: MATERIALS are taxable at
the full Jenks combined rate (OK state 4.5% + Tulsa
County 0.367% + Jenks city 3.65% = 8.517%); LABOR,
demolition/tear-off, steep-charge labor, detach-&-reset
labor, and equipment (dumpsters / haul-off) are NOT
taxable. Carrier line base = $39,256.45 with $1,303.42
material tax applied. Per-line material/labor split applied to
the carrier scope — Shingle 60/40, Underlayment 70/30,
Ice & Water 75/25, Drip edge 65/35, Ridge cap 70/30,
Starter 80/20, Gutters 55/45, Pipe-jack flashing 60/40;
tear-off, steep charge, D&R vents/satellite, and dumpsters
scoped at 0% material — yields a taxable material base of
$18,670.72. Correct material tax at 8.517% = $1,590.19.
Carrier applied $1,303.42. Supplement the locked delta of
$286.77. (This line carries its dollar value directly as RCV;
sales tax is not layered on top of a tax line.)
1.00 EA $286.77 $0.00 $286.77

-- 4 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 5 of 18
# Description Qty Unit Unit Price Tax RCV
RFG-101 RFG PIPELD — Pipe jack / lead boot — REPLACE
(not D&R) — 3-flange lead jack, manufacturer-spec
(OKTU8X_APR26 item RFG_PJKL)
Carrier paid ''Flashing - pipe jack'' at $46.82 EA (10 EA =
$468.20) — that selector covers a generic plastic-collar
pipe-boot R&R. GAF Pro-Field Guide for Steep-Slope
Roofing and manufacturer install instructions require
REPLACEMENT (not detach & reset) when re-roofing: the
EPDM collar bonded to the field shingle cannot be reused
once the shingles below it are removed. A 3-flange lead
jack is the defensible spec for service life and warranty
compliance. OKTU8X_APR26 (April 2026 Tulsa pricing
area), item RFG_PJKL, lead-jack midpoint = $98.50 EA →
10 EA = $985.00. Net material-upgrade delta = $985.00 −
$468.20 = $516.80, plus sales tax on the material delta @
8.517% = $44.02. Locked line RCV = $560.82.
10.00 EA $56.08 $44.02 $560.82
B. Conditional / Pending Documentation
# Description Qty Unit Unit Price Tax RCV
OL-002 RFG SHTHCD — Sheathing 1/2" CDX — recover
into Coverage B (payable when incurred;
conditional on tear-off decking inspection)
IRC R803.1 / R905.2.1 — minimum nailable substrate is
7/16" OSB or 1/2" CDX with gaps ≤ 1/8". Carrier struck this
item through into Coverage B (payable when incurred).
Quantity = full roof area; payable for the SF where
post-tear-off inspection documents non-conforming
decking (gaps, rot, delamination, fastener-holding failure).
PHOTO NEEDED FOR decking gap ≥ 1/8" with tape
measurement AND any rotted/delaminated panels.
6,591.82 SF $2.15 $1,207.06 $15,379.47
GEN-101 GEN PERMIT — Building permit — Jenks / Tulsa
County roof re-roof permit
City of Jenks / Tulsa County permit is required for a
complete tear-off and re-roof on a residential property.
Typical permit fee ranges from $100 to $300 depending on
valuation. Final figure pending AHJ fee schedule
confirmation. PHOTO NEEDED FOR permit application /
receipt.
1.00 EA $200.00 $17.03 $217.03
RFG-102 RFG RVENT — Ridge ventilation — balanced
intake/exhaust per IRC R806.2 (replace mixed
turtle/box vents with continuous ridge vent +
matching soffit intake)
IRC R806.2 requires balanced ventilation with 40-50% of
NFA at the upper portion (within 3 ft of ridge). Carrier
scope re-sets existing turtle vents (6 EA) + box vents (4
EA) without addressing balance. Mixed exhaust
short-circuits airflow. Measured ridge = 214.22 LF
available for a continuous ridge vent system. Quantity
pending attic NFA calculation worksheet. PHOTO
NEEDED FOR attic-ventilation NFA calculation and
existing soffit intake measurement.
214.22 LF $8.50 $155.08 $1,975.95

-- 5 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 6 of 18
# Description Qty Unit Unit Price Tax RCV
RFG-103 RFG TARP — Emergency tarp / temporary repair at
DOL
DOL 5/21/2025 — if the insured incurred emergency tarp
or temporary-repair cost between DOL and adjuster
inspection, the cost is payable as mitigation under the
policy''s duties-after-loss clause. PHOTO NEEDED FOR
DOL-date temporary tarp invoice / receipt.
0.00 HR $0.00 $0.00 $0.00
PNT-101 PNT FAS — Paint fascia / color-match where drip
edge installs
Where new drip edge is installed at eaves and rakes,
painted fascia is disturbed and requires touch-up or full-run
paint to match. Quantity pending tear-off photos showing
fascia condition. PHOTO NEEDED FOR existing fascia
condition at eaves and rakes.
0.00 LF $0.00 $0.00 $0.00
RFG-104 RFG TS — Hail-strike test-square density evidence
(per slope)
Hail-strike density photos with 10x10 test squares per
slope establish the extent of impact damage and support
full-replacement scope. PHOTO NEEDED FOR hail-strike
density per slope (test square photos on each elevation).
0.00 EA $0.00 $0.00 $0.00
RFG-105 RFG SHGSTP — Steep charge true-up —
additional area at 10/12+ pitch (+8.71 SQ)
Carrier applied the 10/12-12/12 steep charge to 57.21 SQ;
total roof area is 65.92 SQ. If the EagleView pitch diagram
shows the full roof at 10/12+, supplement the delta of 8.71
SQ at the same unit price. PHOTO NEEDED FOR
EagleView pitch diagram confirming the steep area.
8.71 SQ $60.01 $44.52 $567.21
GTR-101 GTR VERIFY — Gutter system verification + color
match — confirm style/material/finish on each
elevation
Carrier scoped two gutter systems — 5" aluminum K-style
(294.30 LF) and 6" half-round aluminum (179.67 LF).
Confirm the existing profile, material, and finish on every
elevation so the replacement matches
like-kind-and-quality. PHOTO NEEDED FOR confirmation
of existing gutter style/color/material on each elevation —
overview photo of each gutter run with measurement tape
showing profile and confirmed material (aluminum vs steel
vs copper) and finish (mill / painted / Kynar).
0.00 EA $0.00 $0.00 $0.00
GTR-102 GTR COLOR — Aluminum color match upcharge
— 5% to 10% premium for non-stock color
Where the existing gutter finish is a non-stock /
special-order color, aluminum coil and downspout carry a
5%–10% premium over stock-color pricing. Quantity =
combined gutter run; price pending special-order
confirmation. PRICE PENDING — verify against current
ABC Supply / Beacon special-order pricing. PHOTO
NEEDED FOR existing gutter color sample / paint chip.
0.00 LF $0.00 $0.00 $0.00
GTR-001 GTR D&R — Gutter detach & reset (or R&R) at
eaves where damaged or required for roofing tie-in
Pending elevation photos and LF measurement.
0.00 LF $0.00 $0.00 $0.00

-- 6 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 7 of 18
# Description Qty Unit Unit Price Tax RCV
INT-001 DRY 1/2 — Interior drywall / paint / texture — repair
where storm-related leak occurred
Conditional pending interior moisture documentation,
photos, and room measurements.
0.00 SF $0.00 $0.00 $0.00
GEN-002 GEN ENVCTL — Environmental controls —
zip-wall dust barrier / negative air / air scrubber
Required when interior repairs follow roof leak or tear-off
debris exposure. Verify scope of interior work before
quantifying days.
0.00 DAY $0.00 $0.00 $0.00
GEN-003 FCP MASK — Floor / surface protection — RAM
board or plastic in work areas
Required to protect undamaged finished surfaces during
interior repairs and material movement. Quantify by SF of
protected path/area.
0.00 SF $0.00 $0.00 $0.00
GEN-004 GEN DR — Detach & reset non-damaged fixtures
(toilets, sinks, light fixtures, outlet covers, cabinets)
Non-damaged fixtures must be detached and reset to
access damaged surfaces. Quantify each fixture present in
affected rooms.
0.00 EA $0.00 $0.00 $0.00
GEN-005 GEN PROJM — Project supervision / job-related
overhead (site management, monitoring logs)
Job-related overhead per Xactimate guidance — separate
line items for project managers and on-site supervision.
Not included in GC O&P markup or unit prices.
0.00 DAY $0.00 $0.00 $0.00
DMO-002 DMO DUMPF — Dump fees / disposal — not
bundled into removal line items
Verify carrier scope explicitly excludes dump/disposal fees.
Apply local landfill rates for 65.92 SQ of tear-off +
code-driven add-ons.
0.00 EA $0.00 $0.00 $0.00
FRM-001 FRM HURCL — Hurricane / wind clip installation at
rafter-to-top-plate
Conditional — verify AHJ amendment requires hurricane
clips when reroofing or when more than 50% of roof
framing is exposed.
0.00 EA $0.00 $0.00 $0.00
RFG-013 RFG ENHF — Enhanced fastening — 6-nail pattern
per IRC R905.2.6 (+65.92 SQ)
IRC R905.2.6 / Table R905.2.6.1 mandates 6 fasteners
per shingle in basic wind zones ≥110 mph (3-sec gust) and
on roofs with >4:12 pitch in many AHJs. Verify wind-speed
map for property address. Measured roof = 65.92 SQ.
65.92 SQ $0.00 $0.00 $0.00
GEN-006 GEN ORDLAW — Ordinance / Law
(Code-Upgrade) coverage review — Coverages A,
B, C
Verify policy declarations page for Ordinance or Law
endorsement and its limit. If code-driven items in this
supplement exceed the limit, flag in cover letter and advise
insured of potential out-of-pocket. See Ordinance/Law
page for analysis.
0.00 EA $0.00 $0.00 $0.00

-- 7 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 8 of 18
Recap — Tax, O&P, and Trade Summary
Totals Breakdown
Direct Supplement (before tax) $3,335.99
Sales Tax on Supplement $255.95
Direct Supplement RCV $3,547.92
O&P Base $44,107.79
Overhead (10%) $4,410.78
Profit (10%) $4,410.78
Carrier-Paid O&P (subtracted) $0.00
O&P Reconciliation $8,821.56
Additional RCV Requested $12,369.48
Revised RCV Requested $52,929.35
Trade Summary
Trade RCV Added
GEN $286.77
RFG $3,261.15
Methodology — Three-Trade Rule. Per PDF 05
(O&P Guidelines): a general contractor''s coordination
is reasonably necessary, and 10/10 GC O&P is
warranted, when three or more distinct trades are
involved on the job. Xactimate unit prices include
subcontractor overhead but EXCLUDE GC O&P; GC
O&P is added at the estimate level.
Math reconciliation: revised RCV = carrier current RCV + direct supplement RCV + O&P reconciliation. Deductible reported but not
re-applied. Carrier-paid O&P subtracted to avoid double-counting.
How this O&P math defends against denial. Three denial themes are anticipated and addressed in this packet: (1) "Xactimate already
includes O&P" — Xactware methodology excludes GC O&P from unit prices and requires it to be added at the estimate level; (2) "You''re not
acting as a GC" — supervision, scheduling, and insurance overhead exist regardless of subcontracting structure; (3) "O&P is only for large
jobs" — industry standard ties O&P to the three-trade threshold, not a dollar threshold.

-- 8 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 9 of 18
Ordinance / Law (Code-Upgrade) Coverage Analysis
Coverage Breakdown
Coverage A — Loss to undamaged portion $0.00
Coverage B — Demolition / debris removal (undamaged) $0.00
Coverage C — Increased cost of construction $20,833.60
Total code-driven RCV $20,833.60
Endorsement limit on file $70,761.00
Overage (out-of-pocket exposure) $0.00
Within limit? Yes
Code-Driven Line Items
• OL-001 — RFG DRIP — Drip edge at eaves and rakes —
recover into Coverage B (carrier struck through; required by
current code) ($1,841.92)
• OL-003 — RFG SHTHRN — Re-nail roof deck to current
AHJ fastening pattern (4/6-nail high-wind) ($858.41)
• RFG-101 — RFG PIPELD — Pipe jack / lead boot —
REPLACE (not D&R) — 3-flange lead jack,
manufacturer-spec (OKTU8X_APR26 item RFG_PJKL)
($560.82)
• OL-002 — RFG SHTHCD — Sheathing 1/2" CDX —
recover into Coverage B (payable when incurred; conditional
on tear-off decking inspection) ($15,379.47)
• GEN-101 — GEN PERMIT — Building permit — Jenks /
Tulsa County roof re-roof permit ($217.03)
• RFG-102 — RFG RVENT — Ridge ventilation — balanced
intake/exhaust per IRC R806.2 (replace mixed turtle/box
vents with continuous ridge vent + matching soffit intake)
($1,975.95)
• FRM-001 — FRM HURCL — Hurricane / wind clip
installation at rafter-to-top-plate ($0.00)
• RFG-013 — RFG ENHF — Enhanced fastening — 6-nail
pattern per IRC R905.2.6 (+65.92 SQ) ($0.00)
• GEN-006 — GEN ORDLAW — Ordinance / Law
(Code-Upgrade) coverage review — Coverages A, B, C
($0.00)
Endorsement Status: WITHIN LIMIT
Partial tear-off paid by carrier with code-driven full-replacement triggers in this supplement. If the AHJ enforces a damage-percentage rule,
demolition of the otherwise undamaged remainder belongs in Coverage B (see PDF 07).
Code-driven cost ($20,833.60) is within the declared Ordinance or Law limit ($70,761.00).
Reading the analysis. Coverage A pays for value lost when a code-mandated demolition removes the otherwise-undamaged portion of the
structure. Coverage B pays the cost of that demolition and debris removal. Coverage C — the most common — pays the increased cost of
construction needed to bring the property up to current code. Standard replacement-cost policies do not pay these costs without an
Ordinance or Law endorsement; verify the declarations page before relying on them.

-- 9 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 10 of 18
Code / Scope Support
IRC R905.2.8.5 — Drip edge at eaves and rake edges (Oklahoma amendment)
OKLAHOMA
A drip edge shall be provided at eaves and rake edges of shingle roofs. Adjacent pieces shall overlap a minimum of 2 inches. Drip
edges shall extend a minimum of 0.25 inch below sheathing and extend back on the roof a minimum of 2 inches.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.600993
IRC R905.1.2 — Ice barrier underlayment
OKLAHOMA
In areas where there has been a history of ice forming along the eaves, an ice barrier shall be installed. Many Oklahoma AHJs also
require self-adhering polymer-modified bitumen sheet at valleys and pitch changes per local amendment / manufacturer requirement.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601017
IRC R908.5 — Reinstallation of roof coverings — fastener-holding
OKLAHOMA
Roof coverings shall be installed in compliance with the manufacturer''s instructions. Existing sheathing that does not meet minimum
fastener-holding requirements must be replaced with code-compliant sheathing prior to installation of new roof covering.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601022
IRC R703.4 / R703.8 — Flashing required at roof-to-wall intersections
OKLAHOMA
Approved corrosion-resistant flashing shall be applied at intersections of dissimilar materials and at roof-to-wall intersections. Step
flashing must be integrated behind exterior wall covering, requiring detach & reset of cladding where present.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601028
IRC R806 — Attic ventilation — minimum net free area
OKLAHOMA
Enclosed attic and rafter spaces shall have cross ventilation with a minimum net free ventilating area of 1/150 of the area being vented,
or 1/300 when at least 40% but not more than 50% of required ventilating area is at least 3 ft above the eave/cornice vents. Existing
ventilation that does not meet this ratio must be upgraded as part of the reroofing scope.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601032

-- 10 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 11 of 18
IRC R905.2.6 — Asphalt shingle fastener pattern (6-nail enhanced fastening)
OKLAHOMA
Asphalt shingles shall be fastened in accordance with the manufacturer''s installation instructions, with a minimum of four fasteners per
strip shingle. Six fasteners are required in basic wind zones ≥110 mph (3-sec gust) and on roof slopes greater than the manufacturer''s
standard maximum. Many AHJs have amended this section for tornado/high-wind regions including Oklahoma.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601036
IRC R908 — Reroofing — repair, replacement and recover requirements
OKLAHOMA
Roof recover is not permitted where existing roof or roof covering is water-soaked or has deteriorated to the point that the existing roof
or roof covering is not adequate as a base for additional roofing. Where damaged area exceeds the AHJ threshold, full replacement is
required to obtain a permit. R908.3 governs recover; R908.5 requires deteriorated sheathing be replaced before reinstallation.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601040
IRC R703.10 — Wood siding / fiber-cement nailing pattern
OKLAHOMA
Wood and fiber-cement siding shall be installed in accordance with the manufacturer''s installation instructions and the fastener
schedule of Table R703.10.1 / R703.10.2. Replacement courses must match the original fastening pattern; detach & reset of intact
courses is required to integrate step flashing behind cladding at roof-to-wall intersections.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601043
IRC R905.2.5 — Re-nail roof deck to current fastening pattern when reroofing
OKLAHOMA
Where a roof covering is removed down to the deck (full tear-off), the existing sheathing fasteners must meet current code. AHJs
commonly require re-nailing the deck to the current 4-nail or 6-nail high-wind pattern as a condition of issuing a re-roof permit. Re-nail
labor is separate from new roof-covering installation and not bundled into the shingle install line.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601046
IRC R803.1 — Roof sheathing — minimum thickness and span
OKLAHOMA
Lumber and wood structural panel sheathing shall conform to the minimum thickness for the rafter spacing per Table R803.1. For
typical 24-inch o.c. framing, minimum is 7/16-inch OSB or 1/2-inch CDX plywood. Gaps between panels shall not exceed 1/8 inch.
Sheathing that does not meet minimum thickness, has gaps above 1/8 inch, or no longer holds fasteners adequately must be replaced
before new roof covering is installed.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601049

-- 11 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 12 of 18
IRC R806.2 — Balanced attic ventilation — intake and exhaust
OKLAHOMA
Ventilation openings shall be located to provide cross ventilation. Where the 1/300 ratio is used, at least 40% but not more than 50% of
required ventilating area must be in the upper portion (within 3 ft of ridge) AND a balanced intake must exist at the eaves/soffits. Mixed
exhaust types (ridge + box + turbine) on the same attic short-circuit airflow and violate balanced ventilation; carrier scopes that re-set
existing turtle/box vents instead of installing balanced ridge intake/exhaust may fail final inspection.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601053
ASTM D8257 / D226 — Synthetic underlayment specification
STANDARDS (ASTM)
ASTM D8257 governs synthetic polymer roof underlayment; ASTM D226 governs asphalt-saturated organic felt. Shingle manufacturers
require underlayment conforming to one of these standards as a warranty condition. Synthetic underlayments rated to the shingle
warranty term (typically 30 yr) carry a premium over basic felt and are not interchangeable with the lowest-cost felt at the same line-item
price.
Source: https://www.astm.org/ · Retrieved: 2026-06-03T09:24:28.601058
Mfr Install — Starter Course — Asphalt starter course at eaves and rakes
MANUFACTURER (GAF / OWENS CORNING / CERTAINTEED / ATLAS / TAMKO)
Manufacturer installation instructions require factory-made asphalt starter strip at eaves and rakes for warranty compliance. Field-cut
three-tab starter is not permitted under most laminated shingle warranties.
Source: https://www.gaf.com/en-us/document-library · Retrieved: 2026-06-03T09:24:28.601062
Mfr Install — Hip/Ridge Cap — Manufacturer-matched hip and ridge cap shingles
MANUFACTURER
Hip and ridge cap shingles must be manufacturer-matched to the field shingle. Field-cut three-tab cap voids most laminated-shingle
warranties.
Source: https://www.gaf.com/en-us/document-library · Retrieved: 2026-06-03T09:24:28.601065
Mfr Install — Pipe Boot / Lead Jack — Pipe-jack boot replacement, not D&R
MANUFACTURER (OATEY / PERMA-BOOT / LIFETIME TOOL)
Pipe-jack boots must be REPLACED (not detached & reset) when re-roofing. The EPDM/neoprene collar bonded to the field shingle
cannot be reused once shingles below it are removed. Where the loss involves hail-damaged collars or where the existing collar shows
UV-cracking, a 3-flange lead jack provides a longer service life and meets manufacturer install requirements for a full warranty system.
Source: https://www.oatey.com/professional/roofing · Retrieved: 2026-06-03T09:24:28.601069

-- 12 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 13 of 18
OneClick Code — Address-specific code-requirement data service
MULTI-STATE (US)
OneClick Code provides address-specific reports listing enforceable code line items, permit requirements, and the locally adopted
IRC/IBC edition + amendments. Recommended in PDF 07 (Building Code & Legal Compliance) as the primary code-data lookup.
Integrating the OneClick API enables the agent to retrieve, per loss address, which upgrades are enforced and which are not —
essential evidence against carrier ''code-not-enforced'' denials.
Source: https://www.oneclickcode.com/ · Retrieved: 2026-06-03T09:24:28.601072

-- 13 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 14 of 18
Photo Appendix
No supporting photos attached at submission time. Photos will be provided upon adjuster request or as part of the conditional
documentation packet.

-- 14 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 15 of 18
Photo Needed — Pending Documentation
The following items are listed in Section B (Conditional / Pending Documentation) and require photo evidence before they can
be moved to the Payable Total.
PHOTO NEEDED FOR decking gap ≥ 1/8" close-up with tape measurement
PHOTO NEEDED FOR rotted or delaminated decking panels (post-tear-off)
PHOTO NEEDED FOR attic-ventilation NFA calculation worksheet
PHOTO NEEDED FOR existing soffit intake measurement (per slope)
PHOTO NEEDED FOR DOL-date temporary tarp invoice / receipt
PHOTO NEEDED FOR Jenks / Tulsa County roof permit receipt / application
PHOTO NEEDED FOR hail-strike density per slope (test square photos)
PHOTO NEEDED FOR drip edge missing at eaves and rakes (close-up)
PHOTO NEEDED FOR existing pipe-boot deterioration / collar UV-cracking

-- 15 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 16 of 18
PHOTO NEEDED FOR existing fascia condition at eaves and rakes
PHOTO NEEDED FOR EagleView pitch diagram confirming the steep-charge area
PHOTO NEEDED FOR confirmation of existing gutter style/color/material on each elevation — overview photo
of each gutter run with measurement tape showing profile and confirmed material (aluminum vs steel vs
copper) and finish (mill / painted / Kynar)
PHOTO NEEDED FOR existing gutter color sample / paint chip
PHOTO NEEDED FOR Ridge ventilation — balanced intake/exhaust per IRC R806.2 (replace mixed turtle/box
vents with continuous ridge vent + matching soffit intake) — see line RFG-102 (RFG RVENT).
PHOTO NEEDED FOR Emergency tarp / temporary repair at DOL — see line RFG-103 (RFG TARP).
PHOTO NEEDED FOR Paint fascia / color-match where drip edge installs — see line PNT-101 (PNT FAS).
PHOTO NEEDED FOR Hail-strike test-square density evidence (per slope) — see line RFG-104 (RFG TS).
PHOTO NEEDED FOR Gutter system verification + color match — confirm style/material/finish on each
elevation — see line GTR-101 (GTR VERIFY).
PHOTO NEEDED FOR Aluminum color match upcharge — 5% to 10% premium for non-stock color — see line
GTR-102 (GTR COLOR).
PHOTO NEEDED FOR Gutter detach & reset (or R&R) at eaves where damaged or required for roofing tie-in —
see line GTR-001 (GTR D&R).

-- 16 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 17 of 18
PHOTO NEEDED FOR Interior drywall / paint / texture — repair where storm-related leak occurred — see line
INT-001 (DRY 1/2).

-- 17 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 18 of 18
Final QA Statement
All items listed in Section A (Included in Payable Supplement Total) are supported by at least one of: carrier-scope quantity
mismatch, measurement report, official code citation, manufacturer installation requirement, or field photo. Items lacking
adequate proof at the time of submission have been moved to Section B (Conditional / Pending Documentation) and to the
red PHOTO NEEDED FOR … appendix. They are not included in the requested Additional RCV or Revised RCV.
This packet does not waive any policy term, sublimit, deductible, or coverage decision. Approval, partial approval, denial, or request for
re-inspection remains with the carrier and adjuster of record.
Prepared by Maxx Roofing & Construction LLC
maxxroofing.com · 2026-06-03

-- 18 of 18 --

', 'contractor', 1783850020, 'bc5fcbd5-e674-4523-9d97-509bea219190/d076e325-a152-4aa5-9f5b-91bc22678e79-f1e01f71-da20-4840-844f-5a8a8db2ee6f.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_documents (id, package_id, kind, filename, original_name, mime_type, file_path, ocr_text, side, uploaded_at, storage_path) VALUES ('b7122b30-d0c1-45b1-a2f2-f8b3171fbe57', '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2', 'denial_letter', 'fe44d230-42cb-4e15-abc1-a66ac026db63.pdf', 'SIE_LAU_SUPPLEMENT.pdf', 'application/pdf', '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2/b7122b30-d0c1-45b1-a2f2-f8b3171fbe57-fe44d230-42cb-4e15-abc1-a66ac026db63.pdf', 'Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 1 of 18
Carrier Country Financial
Claim # 600-1327756
Estimate # SIE_LAU4
Insured Sie Lau
Property 308 E 111th St S, Jenks, OK 74037
Date of Loss 2025-05-21
Date Inspected 2026-04-08
Price List OKTU8X_APR26
MAXX SUPPLEMENT
Approval-Ready. Denial-Resistant.
Carrier Current RCV
$40,559.87
Revised RCV Requested
$52,929.35
Additional RCV Requested
$12,369.48
• Deductible of $7,076.00 previously applied by carrier — not re-applied in this supplement.
• O&P strategy: reconcile_full — three-trade rule: 4 trade(s) detected (threshold ≥3 for GC O&P per PDF 05).
This MAXX SUPPLEMENT is submitted for review and approval. All requested line items are supported by carrier-scope
comparison, measurement reconciliation, code/manufacturer citations, and/or field photo evidence. Unsupported items are
excluded from the payable total and listed in the conditional / photo-needed appendix.

-- 1 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 2 of 18
Cover Letter 2026-06-03
RE Supplement to Claim 600-1327756
Insured Sie Lau
Property 308 E 111th St S, Jenks, OK 74037
Date of Loss 2025-05-21
To the adjuster of record at Country Financial:
Please find attached the MAXX SUPPLEMENT for the above-referenced claim. This packet identifies line items omitted,
under-quantified, or under-priced in the original carrier scope. Every item included in the payable total is supported by at least
one of: carrier-scope comparison, measurement reconciliation, code or manufacturer citation, or field photograph. Items
lacking adequate documentation at the time of submission are listed separately in the Conditional / Photo Needed section and
are NOT included in the requested totals.
Summary of totals:
Carrier Current RCV: $40,559.87
Direct Supplement RCV: $3,547.92
O&P Reconciliation: $8,821.56 (strategy: reconcile_full)
Additional RCV Requested: $12,369.48
Revised RCV Requested: $52,929.35
This supplement adds 4 supported line item(s):
General / Site (GEN) — 1 item(s):
• TAX-001 (TAX RECON) — Sales tax reconciliation — material tax recomputed at Jenks/Tulsa combined 8.517% with per-line
material/labor split [1.00 EA, $286.77].
Roofing (RFG) — 3 item(s):
• OL-001 (RFG DRIP) — Drip edge at eaves and rakes — recover into Coverage B (carrier struck through; required by current code)
[663.03 LF, $1,841.92].
• OL-003 (RFG SHTHRN) — Re-nail roof deck to current AHJ fastening pattern (4/6-nail high-wind) [65.92 SQ, $858.41].
• RFG-101 (RFG PIPELD) — Pipe jack / lead boot — REPLACE (not D&R) — 3-flange lead jack, manufacturer-spec (OKTU8X_APR26
item RFG_PJKL) [10.00 EA, $560.82].
This packet is submitted for review and approval. It does not waive any policy term, sublimit, deductible, or coverage decision.
Approval, partial approval, denial, or request for re-inspection remains with the carrier and adjuster of record. We remain
available to provide additional documentation, answer questions, or schedule a re-inspection at the property.

-- 2 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 3 of 18
Respectfully submitted,
Maxx Roofing & Construction LLC
Approval-Ready. Denial-Resistant.
maxxroofing.com

-- 3 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 4 of 18
Supplement Line Item Detail
A. Included in Payable Supplement Total
# Description Qty Unit Unit Price Tax RCV
OL-001 RFG DRIP — Drip edge at eaves and rakes —
recover into Coverage B (carrier struck through;
required by current code)
IRC R905.2.8.5 (Oklahoma adoption) requires drip edge at
eaves and rake edges of asphalt shingle roofs. Measured
perimeter = 663.03 LF. Carrier acknowledged this line and
struck it through into the Coverage B (code-upgrade) pool
— payable when incurred. Coverage D aggregate limit is
$70,761 with ~$54,304 of headroom available after the
carrier''s current Code Upgrade load.
663.03 LF $2.56 $144.56 $1,841.92
OL-003 RFG SHTHRN — Re-nail roof deck to current AHJ
fastening pattern (4/6-nail high-wind)
IRC R905.2.5 — where roof covering is removed down to
deck, existing deck fasteners must meet current code.
Jenks/Tulsa Co. AHJ commonly requires re-nail to 4- or
6-nail high-wind pattern as a condition of issuing the
re-roof permit. Re-nail labor is separate from new shingle
install and not bundled. Quantity = full roof area 65.92 SQ.
Code-upgrade item payable under Coverage B against the
Ordinance/Law endorsement.
65.92 SQ $12.00 $67.37 $858.41
TAX-001 TAX RECON — Sales tax reconciliation — material
tax recomputed at Jenks/Tulsa combined 8.517%
with per-line material/labor split
Oklahoma sales-tax treatment: MATERIALS are taxable at
the full Jenks combined rate (OK state 4.5% + Tulsa
County 0.367% + Jenks city 3.65% = 8.517%); LABOR,
demolition/tear-off, steep-charge labor, detach-&-reset
labor, and equipment (dumpsters / haul-off) are NOT
taxable. Carrier line base = $39,256.45 with $1,303.42
material tax applied. Per-line material/labor split applied to
the carrier scope — Shingle 60/40, Underlayment 70/30,
Ice & Water 75/25, Drip edge 65/35, Ridge cap 70/30,
Starter 80/20, Gutters 55/45, Pipe-jack flashing 60/40;
tear-off, steep charge, D&R vents/satellite, and dumpsters
scoped at 0% material — yields a taxable material base of
$18,670.72. Correct material tax at 8.517% = $1,590.19.
Carrier applied $1,303.42. Supplement the locked delta of
$286.77. (This line carries its dollar value directly as RCV;
sales tax is not layered on top of a tax line.)
1.00 EA $286.77 $0.00 $286.77

-- 4 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 5 of 18
# Description Qty Unit Unit Price Tax RCV
RFG-101 RFG PIPELD — Pipe jack / lead boot — REPLACE
(not D&R) — 3-flange lead jack, manufacturer-spec
(OKTU8X_APR26 item RFG_PJKL)
Carrier paid ''Flashing - pipe jack'' at $46.82 EA (10 EA =
$468.20) — that selector covers a generic plastic-collar
pipe-boot R&R. GAF Pro-Field Guide for Steep-Slope
Roofing and manufacturer install instructions require
REPLACEMENT (not detach & reset) when re-roofing: the
EPDM collar bonded to the field shingle cannot be reused
once the shingles below it are removed. A 3-flange lead
jack is the defensible spec for service life and warranty
compliance. OKTU8X_APR26 (April 2026 Tulsa pricing
area), item RFG_PJKL, lead-jack midpoint = $98.50 EA →
10 EA = $985.00. Net material-upgrade delta = $985.00 −
$468.20 = $516.80, plus sales tax on the material delta @
8.517% = $44.02. Locked line RCV = $560.82.
10.00 EA $56.08 $44.02 $560.82
B. Conditional / Pending Documentation
# Description Qty Unit Unit Price Tax RCV
OL-002 RFG SHTHCD — Sheathing 1/2" CDX — recover
into Coverage B (payable when incurred;
conditional on tear-off decking inspection)
IRC R803.1 / R905.2.1 — minimum nailable substrate is
7/16" OSB or 1/2" CDX with gaps ≤ 1/8". Carrier struck this
item through into Coverage B (payable when incurred).
Quantity = full roof area; payable for the SF where
post-tear-off inspection documents non-conforming
decking (gaps, rot, delamination, fastener-holding failure).
PHOTO NEEDED FOR decking gap ≥ 1/8" with tape
measurement AND any rotted/delaminated panels.
6,591.82 SF $2.15 $1,207.06 $15,379.47
GEN-101 GEN PERMIT — Building permit — Jenks / Tulsa
County roof re-roof permit
City of Jenks / Tulsa County permit is required for a
complete tear-off and re-roof on a residential property.
Typical permit fee ranges from $100 to $300 depending on
valuation. Final figure pending AHJ fee schedule
confirmation. PHOTO NEEDED FOR permit application /
receipt.
1.00 EA $200.00 $17.03 $217.03
RFG-102 RFG RVENT — Ridge ventilation — balanced
intake/exhaust per IRC R806.2 (replace mixed
turtle/box vents with continuous ridge vent +
matching soffit intake)
IRC R806.2 requires balanced ventilation with 40-50% of
NFA at the upper portion (within 3 ft of ridge). Carrier
scope re-sets existing turtle vents (6 EA) + box vents (4
EA) without addressing balance. Mixed exhaust
short-circuits airflow. Measured ridge = 214.22 LF
available for a continuous ridge vent system. Quantity
pending attic NFA calculation worksheet. PHOTO
NEEDED FOR attic-ventilation NFA calculation and
existing soffit intake measurement.
214.22 LF $8.50 $155.08 $1,975.95

-- 5 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 6 of 18
# Description Qty Unit Unit Price Tax RCV
RFG-103 RFG TARP — Emergency tarp / temporary repair at
DOL
DOL 5/21/2025 — if the insured incurred emergency tarp
or temporary-repair cost between DOL and adjuster
inspection, the cost is payable as mitigation under the
policy''s duties-after-loss clause. PHOTO NEEDED FOR
DOL-date temporary tarp invoice / receipt.
0.00 HR $0.00 $0.00 $0.00
PNT-101 PNT FAS — Paint fascia / color-match where drip
edge installs
Where new drip edge is installed at eaves and rakes,
painted fascia is disturbed and requires touch-up or full-run
paint to match. Quantity pending tear-off photos showing
fascia condition. PHOTO NEEDED FOR existing fascia
condition at eaves and rakes.
0.00 LF $0.00 $0.00 $0.00
RFG-104 RFG TS — Hail-strike test-square density evidence
(per slope)
Hail-strike density photos with 10x10 test squares per
slope establish the extent of impact damage and support
full-replacement scope. PHOTO NEEDED FOR hail-strike
density per slope (test square photos on each elevation).
0.00 EA $0.00 $0.00 $0.00
RFG-105 RFG SHGSTP — Steep charge true-up —
additional area at 10/12+ pitch (+8.71 SQ)
Carrier applied the 10/12-12/12 steep charge to 57.21 SQ;
total roof area is 65.92 SQ. If the EagleView pitch diagram
shows the full roof at 10/12+, supplement the delta of 8.71
SQ at the same unit price. PHOTO NEEDED FOR
EagleView pitch diagram confirming the steep area.
8.71 SQ $60.01 $44.52 $567.21
GTR-101 GTR VERIFY — Gutter system verification + color
match — confirm style/material/finish on each
elevation
Carrier scoped two gutter systems — 5" aluminum K-style
(294.30 LF) and 6" half-round aluminum (179.67 LF).
Confirm the existing profile, material, and finish on every
elevation so the replacement matches
like-kind-and-quality. PHOTO NEEDED FOR confirmation
of existing gutter style/color/material on each elevation —
overview photo of each gutter run with measurement tape
showing profile and confirmed material (aluminum vs steel
vs copper) and finish (mill / painted / Kynar).
0.00 EA $0.00 $0.00 $0.00
GTR-102 GTR COLOR — Aluminum color match upcharge
— 5% to 10% premium for non-stock color
Where the existing gutter finish is a non-stock /
special-order color, aluminum coil and downspout carry a
5%–10% premium over stock-color pricing. Quantity =
combined gutter run; price pending special-order
confirmation. PRICE PENDING — verify against current
ABC Supply / Beacon special-order pricing. PHOTO
NEEDED FOR existing gutter color sample / paint chip.
0.00 LF $0.00 $0.00 $0.00
GTR-001 GTR D&R — Gutter detach & reset (or R&R) at
eaves where damaged or required for roofing tie-in
Pending elevation photos and LF measurement.
0.00 LF $0.00 $0.00 $0.00

-- 6 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 7 of 18
# Description Qty Unit Unit Price Tax RCV
INT-001 DRY 1/2 — Interior drywall / paint / texture — repair
where storm-related leak occurred
Conditional pending interior moisture documentation,
photos, and room measurements.
0.00 SF $0.00 $0.00 $0.00
GEN-002 GEN ENVCTL — Environmental controls —
zip-wall dust barrier / negative air / air scrubber
Required when interior repairs follow roof leak or tear-off
debris exposure. Verify scope of interior work before
quantifying days.
0.00 DAY $0.00 $0.00 $0.00
GEN-003 FCP MASK — Floor / surface protection — RAM
board or plastic in work areas
Required to protect undamaged finished surfaces during
interior repairs and material movement. Quantify by SF of
protected path/area.
0.00 SF $0.00 $0.00 $0.00
GEN-004 GEN DR — Detach & reset non-damaged fixtures
(toilets, sinks, light fixtures, outlet covers, cabinets)
Non-damaged fixtures must be detached and reset to
access damaged surfaces. Quantify each fixture present in
affected rooms.
0.00 EA $0.00 $0.00 $0.00
GEN-005 GEN PROJM — Project supervision / job-related
overhead (site management, monitoring logs)
Job-related overhead per Xactimate guidance — separate
line items for project managers and on-site supervision.
Not included in GC O&P markup or unit prices.
0.00 DAY $0.00 $0.00 $0.00
DMO-002 DMO DUMPF — Dump fees / disposal — not
bundled into removal line items
Verify carrier scope explicitly excludes dump/disposal fees.
Apply local landfill rates for 65.92 SQ of tear-off +
code-driven add-ons.
0.00 EA $0.00 $0.00 $0.00
FRM-001 FRM HURCL — Hurricane / wind clip installation at
rafter-to-top-plate
Conditional — verify AHJ amendment requires hurricane
clips when reroofing or when more than 50% of roof
framing is exposed.
0.00 EA $0.00 $0.00 $0.00
RFG-013 RFG ENHF — Enhanced fastening — 6-nail pattern
per IRC R905.2.6 (+65.92 SQ)
IRC R905.2.6 / Table R905.2.6.1 mandates 6 fasteners
per shingle in basic wind zones ≥110 mph (3-sec gust) and
on roofs with >4:12 pitch in many AHJs. Verify wind-speed
map for property address. Measured roof = 65.92 SQ.
65.92 SQ $0.00 $0.00 $0.00
GEN-006 GEN ORDLAW — Ordinance / Law
(Code-Upgrade) coverage review — Coverages A,
B, C
Verify policy declarations page for Ordinance or Law
endorsement and its limit. If code-driven items in this
supplement exceed the limit, flag in cover letter and advise
insured of potential out-of-pocket. See Ordinance/Law
page for analysis.
0.00 EA $0.00 $0.00 $0.00

-- 7 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 8 of 18
Recap — Tax, O&P, and Trade Summary
Totals Breakdown
Direct Supplement (before tax) $3,335.99
Sales Tax on Supplement $255.95
Direct Supplement RCV $3,547.92
O&P Base $44,107.79
Overhead (10%) $4,410.78
Profit (10%) $4,410.78
Carrier-Paid O&P (subtracted) $0.00
O&P Reconciliation $8,821.56
Additional RCV Requested $12,369.48
Revised RCV Requested $52,929.35
Trade Summary
Trade RCV Added
GEN $286.77
RFG $3,261.15
Methodology — Three-Trade Rule. Per PDF 05
(O&P Guidelines): a general contractor''s coordination
is reasonably necessary, and 10/10 GC O&P is
warranted, when three or more distinct trades are
involved on the job. Xactimate unit prices include
subcontractor overhead but EXCLUDE GC O&P; GC
O&P is added at the estimate level.
Math reconciliation: revised RCV = carrier current RCV + direct supplement RCV + O&P reconciliation. Deductible reported but not
re-applied. Carrier-paid O&P subtracted to avoid double-counting.
How this O&P math defends against denial. Three denial themes are anticipated and addressed in this packet: (1) "Xactimate already
includes O&P" — Xactware methodology excludes GC O&P from unit prices and requires it to be added at the estimate level; (2) "You''re not
acting as a GC" — supervision, scheduling, and insurance overhead exist regardless of subcontracting structure; (3) "O&P is only for large
jobs" — industry standard ties O&P to the three-trade threshold, not a dollar threshold.

-- 8 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 9 of 18
Ordinance / Law (Code-Upgrade) Coverage Analysis
Coverage Breakdown
Coverage A — Loss to undamaged portion $0.00
Coverage B — Demolition / debris removal (undamaged) $0.00
Coverage C — Increased cost of construction $20,833.60
Total code-driven RCV $20,833.60
Endorsement limit on file $70,761.00
Overage (out-of-pocket exposure) $0.00
Within limit? Yes
Code-Driven Line Items
• OL-001 — RFG DRIP — Drip edge at eaves and rakes —
recover into Coverage B (carrier struck through; required by
current code) ($1,841.92)
• OL-003 — RFG SHTHRN — Re-nail roof deck to current
AHJ fastening pattern (4/6-nail high-wind) ($858.41)
• RFG-101 — RFG PIPELD — Pipe jack / lead boot —
REPLACE (not D&R) — 3-flange lead jack,
manufacturer-spec (OKTU8X_APR26 item RFG_PJKL)
($560.82)
• OL-002 — RFG SHTHCD — Sheathing 1/2" CDX —
recover into Coverage B (payable when incurred; conditional
on tear-off decking inspection) ($15,379.47)
• GEN-101 — GEN PERMIT — Building permit — Jenks /
Tulsa County roof re-roof permit ($217.03)
• RFG-102 — RFG RVENT — Ridge ventilation — balanced
intake/exhaust per IRC R806.2 (replace mixed turtle/box
vents with continuous ridge vent + matching soffit intake)
($1,975.95)
• FRM-001 — FRM HURCL — Hurricane / wind clip
installation at rafter-to-top-plate ($0.00)
• RFG-013 — RFG ENHF — Enhanced fastening — 6-nail
pattern per IRC R905.2.6 (+65.92 SQ) ($0.00)
• GEN-006 — GEN ORDLAW — Ordinance / Law
(Code-Upgrade) coverage review — Coverages A, B, C
($0.00)
Endorsement Status: WITHIN LIMIT
Partial tear-off paid by carrier with code-driven full-replacement triggers in this supplement. If the AHJ enforces a damage-percentage rule,
demolition of the otherwise undamaged remainder belongs in Coverage B (see PDF 07).
Code-driven cost ($20,833.60) is within the declared Ordinance or Law limit ($70,761.00).
Reading the analysis. Coverage A pays for value lost when a code-mandated demolition removes the otherwise-undamaged portion of the
structure. Coverage B pays the cost of that demolition and debris removal. Coverage C — the most common — pays the increased cost of
construction needed to bring the property up to current code. Standard replacement-cost policies do not pay these costs without an
Ordinance or Law endorsement; verify the declarations page before relying on them.

-- 9 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 10 of 18
Code / Scope Support
IRC R905.2.8.5 — Drip edge at eaves and rake edges (Oklahoma amendment)
OKLAHOMA
A drip edge shall be provided at eaves and rake edges of shingle roofs. Adjacent pieces shall overlap a minimum of 2 inches. Drip
edges shall extend a minimum of 0.25 inch below sheathing and extend back on the roof a minimum of 2 inches.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.600993
IRC R905.1.2 — Ice barrier underlayment
OKLAHOMA
In areas where there has been a history of ice forming along the eaves, an ice barrier shall be installed. Many Oklahoma AHJs also
require self-adhering polymer-modified bitumen sheet at valleys and pitch changes per local amendment / manufacturer requirement.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601017
IRC R908.5 — Reinstallation of roof coverings — fastener-holding
OKLAHOMA
Roof coverings shall be installed in compliance with the manufacturer''s instructions. Existing sheathing that does not meet minimum
fastener-holding requirements must be replaced with code-compliant sheathing prior to installation of new roof covering.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601022
IRC R703.4 / R703.8 — Flashing required at roof-to-wall intersections
OKLAHOMA
Approved corrosion-resistant flashing shall be applied at intersections of dissimilar materials and at roof-to-wall intersections. Step
flashing must be integrated behind exterior wall covering, requiring detach & reset of cladding where present.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601028
IRC R806 — Attic ventilation — minimum net free area
OKLAHOMA
Enclosed attic and rafter spaces shall have cross ventilation with a minimum net free ventilating area of 1/150 of the area being vented,
or 1/300 when at least 40% but not more than 50% of required ventilating area is at least 3 ft above the eave/cornice vents. Existing
ventilation that does not meet this ratio must be upgraded as part of the reroofing scope.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601032

-- 10 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 11 of 18
IRC R905.2.6 — Asphalt shingle fastener pattern (6-nail enhanced fastening)
OKLAHOMA
Asphalt shingles shall be fastened in accordance with the manufacturer''s installation instructions, with a minimum of four fasteners per
strip shingle. Six fasteners are required in basic wind zones ≥110 mph (3-sec gust) and on roof slopes greater than the manufacturer''s
standard maximum. Many AHJs have amended this section for tornado/high-wind regions including Oklahoma.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601036
IRC R908 — Reroofing — repair, replacement and recover requirements
OKLAHOMA
Roof recover is not permitted where existing roof or roof covering is water-soaked or has deteriorated to the point that the existing roof
or roof covering is not adequate as a base for additional roofing. Where damaged area exceeds the AHJ threshold, full replacement is
required to obtain a permit. R908.3 governs recover; R908.5 requires deteriorated sheathing be replaced before reinstallation.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601040
IRC R703.10 — Wood siding / fiber-cement nailing pattern
OKLAHOMA
Wood and fiber-cement siding shall be installed in accordance with the manufacturer''s installation instructions and the fastener
schedule of Table R703.10.1 / R703.10.2. Replacement courses must match the original fastening pattern; detach & reset of intact
courses is required to integrate step flashing behind cladding at roof-to-wall intersections.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601043
IRC R905.2.5 — Re-nail roof deck to current fastening pattern when reroofing
OKLAHOMA
Where a roof covering is removed down to the deck (full tear-off), the existing sheathing fasteners must meet current code. AHJs
commonly require re-nailing the deck to the current 4-nail or 6-nail high-wind pattern as a condition of issuing a re-roof permit. Re-nail
labor is separate from new roof-covering installation and not bundled into the shingle install line.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601046
IRC R803.1 — Roof sheathing — minimum thickness and span
OKLAHOMA
Lumber and wood structural panel sheathing shall conform to the minimum thickness for the rafter spacing per Table R803.1. For
typical 24-inch o.c. framing, minimum is 7/16-inch OSB or 1/2-inch CDX plywood. Gaps between panels shall not exceed 1/8 inch.
Sheathing that does not meet minimum thickness, has gaps above 1/8 inch, or no longer holds fasteners adequately must be replaced
before new roof covering is installed.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601049

-- 11 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 12 of 18
IRC R806.2 — Balanced attic ventilation — intake and exhaust
OKLAHOMA
Ventilation openings shall be located to provide cross ventilation. Where the 1/300 ratio is used, at least 40% but not more than 50% of
required ventilating area must be in the upper portion (within 3 ft of ridge) AND a balanced intake must exist at the eaves/soffits. Mixed
exhaust types (ridge + box + turbine) on the same attic short-circuit airflow and violate balanced ventilation; carrier scopes that re-set
existing turtle/box vents instead of installing balanced ridge intake/exhaust may fail final inspection.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601053
ASTM D8257 / D226 — Synthetic underlayment specification
STANDARDS (ASTM)
ASTM D8257 governs synthetic polymer roof underlayment; ASTM D226 governs asphalt-saturated organic felt. Shingle manufacturers
require underlayment conforming to one of these standards as a warranty condition. Synthetic underlayments rated to the shingle
warranty term (typically 30 yr) carry a premium over basic felt and are not interchangeable with the lowest-cost felt at the same line-item
price.
Source: https://www.astm.org/ · Retrieved: 2026-06-03T09:24:28.601058
Mfr Install — Starter Course — Asphalt starter course at eaves and rakes
MANUFACTURER (GAF / OWENS CORNING / CERTAINTEED / ATLAS / TAMKO)
Manufacturer installation instructions require factory-made asphalt starter strip at eaves and rakes for warranty compliance. Field-cut
three-tab starter is not permitted under most laminated shingle warranties.
Source: https://www.gaf.com/en-us/document-library · Retrieved: 2026-06-03T09:24:28.601062
Mfr Install — Hip/Ridge Cap — Manufacturer-matched hip and ridge cap shingles
MANUFACTURER
Hip and ridge cap shingles must be manufacturer-matched to the field shingle. Field-cut three-tab cap voids most laminated-shingle
warranties.
Source: https://www.gaf.com/en-us/document-library · Retrieved: 2026-06-03T09:24:28.601065
Mfr Install — Pipe Boot / Lead Jack — Pipe-jack boot replacement, not D&R
MANUFACTURER (OATEY / PERMA-BOOT / LIFETIME TOOL)
Pipe-jack boots must be REPLACED (not detached & reset) when re-roofing. The EPDM/neoprene collar bonded to the field shingle
cannot be reused once shingles below it are removed. Where the loss involves hail-damaged collars or where the existing collar shows
UV-cracking, a 3-flange lead jack provides a longer service life and meets manufacturer install requirements for a full warranty system.
Source: https://www.oatey.com/professional/roofing · Retrieved: 2026-06-03T09:24:28.601069

-- 12 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 13 of 18
OneClick Code — Address-specific code-requirement data service
MULTI-STATE (US)
OneClick Code provides address-specific reports listing enforceable code line items, permit requirements, and the locally adopted
IRC/IBC edition + amendments. Recommended in PDF 07 (Building Code & Legal Compliance) as the primary code-data lookup.
Integrating the OneClick API enables the agent to retrieve, per loss address, which upgrades are enforced and which are not —
essential evidence against carrier ''code-not-enforced'' denials.
Source: https://www.oneclickcode.com/ · Retrieved: 2026-06-03T09:24:28.601072

-- 13 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 14 of 18
Photo Appendix
No supporting photos attached at submission time. Photos will be provided upon adjuster request or as part of the conditional
documentation packet.

-- 14 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 15 of 18
Photo Needed — Pending Documentation
The following items are listed in Section B (Conditional / Pending Documentation) and require photo evidence before they can
be moved to the Payable Total.
PHOTO NEEDED FOR decking gap ≥ 1/8" close-up with tape measurement
PHOTO NEEDED FOR rotted or delaminated decking panels (post-tear-off)
PHOTO NEEDED FOR attic-ventilation NFA calculation worksheet
PHOTO NEEDED FOR existing soffit intake measurement (per slope)
PHOTO NEEDED FOR DOL-date temporary tarp invoice / receipt
PHOTO NEEDED FOR Jenks / Tulsa County roof permit receipt / application
PHOTO NEEDED FOR hail-strike density per slope (test square photos)
PHOTO NEEDED FOR drip edge missing at eaves and rakes (close-up)
PHOTO NEEDED FOR existing pipe-boot deterioration / collar UV-cracking

-- 15 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 16 of 18
PHOTO NEEDED FOR existing fascia condition at eaves and rakes
PHOTO NEEDED FOR EagleView pitch diagram confirming the steep-charge area
PHOTO NEEDED FOR confirmation of existing gutter style/color/material on each elevation — overview photo
of each gutter run with measurement tape showing profile and confirmed material (aluminum vs steel vs
copper) and finish (mill / painted / Kynar)
PHOTO NEEDED FOR existing gutter color sample / paint chip
PHOTO NEEDED FOR Ridge ventilation — balanced intake/exhaust per IRC R806.2 (replace mixed turtle/box
vents with continuous ridge vent + matching soffit intake) — see line RFG-102 (RFG RVENT).
PHOTO NEEDED FOR Emergency tarp / temporary repair at DOL — see line RFG-103 (RFG TARP).
PHOTO NEEDED FOR Paint fascia / color-match where drip edge installs — see line PNT-101 (PNT FAS).
PHOTO NEEDED FOR Hail-strike test-square density evidence (per slope) — see line RFG-104 (RFG TS).
PHOTO NEEDED FOR Gutter system verification + color match — confirm style/material/finish on each
elevation — see line GTR-101 (GTR VERIFY).
PHOTO NEEDED FOR Aluminum color match upcharge — 5% to 10% premium for non-stock color — see line
GTR-102 (GTR COLOR).
PHOTO NEEDED FOR Gutter detach & reset (or R&R) at eaves where damaged or required for roofing tie-in —
see line GTR-001 (GTR D&R).

-- 16 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 17 of 18
PHOTO NEEDED FOR Interior drywall / paint / texture — repair where storm-related leak occurred — see line
INT-001 (DRY 1/2).

-- 17 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 18 of 18
Final QA Statement
All items listed in Section A (Included in Payable Supplement Total) are supported by at least one of: carrier-scope quantity
mismatch, measurement report, official code citation, manufacturer installation requirement, or field photo. Items lacking
adequate proof at the time of submission have been moved to Section B (Conditional / Pending Documentation) and to the
red PHOTO NEEDED FOR … appendix. They are not included in the requested Additional RCV or Revised RCV.
This packet does not waive any policy term, sublimit, deductible, or coverage decision. Approval, partial approval, denial, or request for
re-inspection remains with the carrier and adjuster of record.
Prepared by Maxx Roofing & Construction LLC
maxxroofing.com · 2026-06-03

-- 18 of 18 --

', 'carrier', 1783850046, '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2/b7122b30-d0c1-45b1-a2f2-f8b3171fbe57-fe44d230-42cb-4e15-abc1-a66ac026db63.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_documents (id, package_id, kind, filename, original_name, mime_type, file_path, ocr_text, side, uploaded_at, storage_path) VALUES ('bea88099-7f03-4e02-b540-0a1bfcf0f255', '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2', 'contractor_estimate', '9cfd3eb7-badf-4f1b-8daa-4cd8f727d767.pdf', 'SIE_LAU_SUPPLEMENT.pdf', 'application/pdf', '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2/bea88099-7f03-4e02-b540-0a1bfcf0f255-9cfd3eb7-badf-4f1b-8daa-4cd8f727d767.pdf', 'Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 1 of 18
Carrier Country Financial
Claim # 600-1327756
Estimate # SIE_LAU4
Insured Sie Lau
Property 308 E 111th St S, Jenks, OK 74037
Date of Loss 2025-05-21
Date Inspected 2026-04-08
Price List OKTU8X_APR26
MAXX SUPPLEMENT
Approval-Ready. Denial-Resistant.
Carrier Current RCV
$40,559.87
Revised RCV Requested
$52,929.35
Additional RCV Requested
$12,369.48
• Deductible of $7,076.00 previously applied by carrier — not re-applied in this supplement.
• O&P strategy: reconcile_full — three-trade rule: 4 trade(s) detected (threshold ≥3 for GC O&P per PDF 05).
This MAXX SUPPLEMENT is submitted for review and approval. All requested line items are supported by carrier-scope
comparison, measurement reconciliation, code/manufacturer citations, and/or field photo evidence. Unsupported items are
excluded from the payable total and listed in the conditional / photo-needed appendix.

-- 1 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 2 of 18
Cover Letter 2026-06-03
RE Supplement to Claim 600-1327756
Insured Sie Lau
Property 308 E 111th St S, Jenks, OK 74037
Date of Loss 2025-05-21
To the adjuster of record at Country Financial:
Please find attached the MAXX SUPPLEMENT for the above-referenced claim. This packet identifies line items omitted,
under-quantified, or under-priced in the original carrier scope. Every item included in the payable total is supported by at least
one of: carrier-scope comparison, measurement reconciliation, code or manufacturer citation, or field photograph. Items
lacking adequate documentation at the time of submission are listed separately in the Conditional / Photo Needed section and
are NOT included in the requested totals.
Summary of totals:
Carrier Current RCV: $40,559.87
Direct Supplement RCV: $3,547.92
O&P Reconciliation: $8,821.56 (strategy: reconcile_full)
Additional RCV Requested: $12,369.48
Revised RCV Requested: $52,929.35
This supplement adds 4 supported line item(s):
General / Site (GEN) — 1 item(s):
• TAX-001 (TAX RECON) — Sales tax reconciliation — material tax recomputed at Jenks/Tulsa combined 8.517% with per-line
material/labor split [1.00 EA, $286.77].
Roofing (RFG) — 3 item(s):
• OL-001 (RFG DRIP) — Drip edge at eaves and rakes — recover into Coverage B (carrier struck through; required by current code)
[663.03 LF, $1,841.92].
• OL-003 (RFG SHTHRN) — Re-nail roof deck to current AHJ fastening pattern (4/6-nail high-wind) [65.92 SQ, $858.41].
• RFG-101 (RFG PIPELD) — Pipe jack / lead boot — REPLACE (not D&R) — 3-flange lead jack, manufacturer-spec (OKTU8X_APR26
item RFG_PJKL) [10.00 EA, $560.82].
This packet is submitted for review and approval. It does not waive any policy term, sublimit, deductible, or coverage decision.
Approval, partial approval, denial, or request for re-inspection remains with the carrier and adjuster of record. We remain
available to provide additional documentation, answer questions, or schedule a re-inspection at the property.

-- 2 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 3 of 18
Respectfully submitted,
Maxx Roofing & Construction LLC
Approval-Ready. Denial-Resistant.
maxxroofing.com

-- 3 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 4 of 18
Supplement Line Item Detail
A. Included in Payable Supplement Total
# Description Qty Unit Unit Price Tax RCV
OL-001 RFG DRIP — Drip edge at eaves and rakes —
recover into Coverage B (carrier struck through;
required by current code)
IRC R905.2.8.5 (Oklahoma adoption) requires drip edge at
eaves and rake edges of asphalt shingle roofs. Measured
perimeter = 663.03 LF. Carrier acknowledged this line and
struck it through into the Coverage B (code-upgrade) pool
— payable when incurred. Coverage D aggregate limit is
$70,761 with ~$54,304 of headroom available after the
carrier''s current Code Upgrade load.
663.03 LF $2.56 $144.56 $1,841.92
OL-003 RFG SHTHRN — Re-nail roof deck to current AHJ
fastening pattern (4/6-nail high-wind)
IRC R905.2.5 — where roof covering is removed down to
deck, existing deck fasteners must meet current code.
Jenks/Tulsa Co. AHJ commonly requires re-nail to 4- or
6-nail high-wind pattern as a condition of issuing the
re-roof permit. Re-nail labor is separate from new shingle
install and not bundled. Quantity = full roof area 65.92 SQ.
Code-upgrade item payable under Coverage B against the
Ordinance/Law endorsement.
65.92 SQ $12.00 $67.37 $858.41
TAX-001 TAX RECON — Sales tax reconciliation — material
tax recomputed at Jenks/Tulsa combined 8.517%
with per-line material/labor split
Oklahoma sales-tax treatment: MATERIALS are taxable at
the full Jenks combined rate (OK state 4.5% + Tulsa
County 0.367% + Jenks city 3.65% = 8.517%); LABOR,
demolition/tear-off, steep-charge labor, detach-&-reset
labor, and equipment (dumpsters / haul-off) are NOT
taxable. Carrier line base = $39,256.45 with $1,303.42
material tax applied. Per-line material/labor split applied to
the carrier scope — Shingle 60/40, Underlayment 70/30,
Ice & Water 75/25, Drip edge 65/35, Ridge cap 70/30,
Starter 80/20, Gutters 55/45, Pipe-jack flashing 60/40;
tear-off, steep charge, D&R vents/satellite, and dumpsters
scoped at 0% material — yields a taxable material base of
$18,670.72. Correct material tax at 8.517% = $1,590.19.
Carrier applied $1,303.42. Supplement the locked delta of
$286.77. (This line carries its dollar value directly as RCV;
sales tax is not layered on top of a tax line.)
1.00 EA $286.77 $0.00 $286.77

-- 4 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 5 of 18
# Description Qty Unit Unit Price Tax RCV
RFG-101 RFG PIPELD — Pipe jack / lead boot — REPLACE
(not D&R) — 3-flange lead jack, manufacturer-spec
(OKTU8X_APR26 item RFG_PJKL)
Carrier paid ''Flashing - pipe jack'' at $46.82 EA (10 EA =
$468.20) — that selector covers a generic plastic-collar
pipe-boot R&R. GAF Pro-Field Guide for Steep-Slope
Roofing and manufacturer install instructions require
REPLACEMENT (not detach & reset) when re-roofing: the
EPDM collar bonded to the field shingle cannot be reused
once the shingles below it are removed. A 3-flange lead
jack is the defensible spec for service life and warranty
compliance. OKTU8X_APR26 (April 2026 Tulsa pricing
area), item RFG_PJKL, lead-jack midpoint = $98.50 EA →
10 EA = $985.00. Net material-upgrade delta = $985.00 −
$468.20 = $516.80, plus sales tax on the material delta @
8.517% = $44.02. Locked line RCV = $560.82.
10.00 EA $56.08 $44.02 $560.82
B. Conditional / Pending Documentation
# Description Qty Unit Unit Price Tax RCV
OL-002 RFG SHTHCD — Sheathing 1/2" CDX — recover
into Coverage B (payable when incurred;
conditional on tear-off decking inspection)
IRC R803.1 / R905.2.1 — minimum nailable substrate is
7/16" OSB or 1/2" CDX with gaps ≤ 1/8". Carrier struck this
item through into Coverage B (payable when incurred).
Quantity = full roof area; payable for the SF where
post-tear-off inspection documents non-conforming
decking (gaps, rot, delamination, fastener-holding failure).
PHOTO NEEDED FOR decking gap ≥ 1/8" with tape
measurement AND any rotted/delaminated panels.
6,591.82 SF $2.15 $1,207.06 $15,379.47
GEN-101 GEN PERMIT — Building permit — Jenks / Tulsa
County roof re-roof permit
City of Jenks / Tulsa County permit is required for a
complete tear-off and re-roof on a residential property.
Typical permit fee ranges from $100 to $300 depending on
valuation. Final figure pending AHJ fee schedule
confirmation. PHOTO NEEDED FOR permit application /
receipt.
1.00 EA $200.00 $17.03 $217.03
RFG-102 RFG RVENT — Ridge ventilation — balanced
intake/exhaust per IRC R806.2 (replace mixed
turtle/box vents with continuous ridge vent +
matching soffit intake)
IRC R806.2 requires balanced ventilation with 40-50% of
NFA at the upper portion (within 3 ft of ridge). Carrier
scope re-sets existing turtle vents (6 EA) + box vents (4
EA) without addressing balance. Mixed exhaust
short-circuits airflow. Measured ridge = 214.22 LF
available for a continuous ridge vent system. Quantity
pending attic NFA calculation worksheet. PHOTO
NEEDED FOR attic-ventilation NFA calculation and
existing soffit intake measurement.
214.22 LF $8.50 $155.08 $1,975.95

-- 5 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 6 of 18
# Description Qty Unit Unit Price Tax RCV
RFG-103 RFG TARP — Emergency tarp / temporary repair at
DOL
DOL 5/21/2025 — if the insured incurred emergency tarp
or temporary-repair cost between DOL and adjuster
inspection, the cost is payable as mitigation under the
policy''s duties-after-loss clause. PHOTO NEEDED FOR
DOL-date temporary tarp invoice / receipt.
0.00 HR $0.00 $0.00 $0.00
PNT-101 PNT FAS — Paint fascia / color-match where drip
edge installs
Where new drip edge is installed at eaves and rakes,
painted fascia is disturbed and requires touch-up or full-run
paint to match. Quantity pending tear-off photos showing
fascia condition. PHOTO NEEDED FOR existing fascia
condition at eaves and rakes.
0.00 LF $0.00 $0.00 $0.00
RFG-104 RFG TS — Hail-strike test-square density evidence
(per slope)
Hail-strike density photos with 10x10 test squares per
slope establish the extent of impact damage and support
full-replacement scope. PHOTO NEEDED FOR hail-strike
density per slope (test square photos on each elevation).
0.00 EA $0.00 $0.00 $0.00
RFG-105 RFG SHGSTP — Steep charge true-up —
additional area at 10/12+ pitch (+8.71 SQ)
Carrier applied the 10/12-12/12 steep charge to 57.21 SQ;
total roof area is 65.92 SQ. If the EagleView pitch diagram
shows the full roof at 10/12+, supplement the delta of 8.71
SQ at the same unit price. PHOTO NEEDED FOR
EagleView pitch diagram confirming the steep area.
8.71 SQ $60.01 $44.52 $567.21
GTR-101 GTR VERIFY — Gutter system verification + color
match — confirm style/material/finish on each
elevation
Carrier scoped two gutter systems — 5" aluminum K-style
(294.30 LF) and 6" half-round aluminum (179.67 LF).
Confirm the existing profile, material, and finish on every
elevation so the replacement matches
like-kind-and-quality. PHOTO NEEDED FOR confirmation
of existing gutter style/color/material on each elevation —
overview photo of each gutter run with measurement tape
showing profile and confirmed material (aluminum vs steel
vs copper) and finish (mill / painted / Kynar).
0.00 EA $0.00 $0.00 $0.00
GTR-102 GTR COLOR — Aluminum color match upcharge
— 5% to 10% premium for non-stock color
Where the existing gutter finish is a non-stock /
special-order color, aluminum coil and downspout carry a
5%–10% premium over stock-color pricing. Quantity =
combined gutter run; price pending special-order
confirmation. PRICE PENDING — verify against current
ABC Supply / Beacon special-order pricing. PHOTO
NEEDED FOR existing gutter color sample / paint chip.
0.00 LF $0.00 $0.00 $0.00
GTR-001 GTR D&R — Gutter detach & reset (or R&R) at
eaves where damaged or required for roofing tie-in
Pending elevation photos and LF measurement.
0.00 LF $0.00 $0.00 $0.00

-- 6 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 7 of 18
# Description Qty Unit Unit Price Tax RCV
INT-001 DRY 1/2 — Interior drywall / paint / texture — repair
where storm-related leak occurred
Conditional pending interior moisture documentation,
photos, and room measurements.
0.00 SF $0.00 $0.00 $0.00
GEN-002 GEN ENVCTL — Environmental controls —
zip-wall dust barrier / negative air / air scrubber
Required when interior repairs follow roof leak or tear-off
debris exposure. Verify scope of interior work before
quantifying days.
0.00 DAY $0.00 $0.00 $0.00
GEN-003 FCP MASK — Floor / surface protection — RAM
board or plastic in work areas
Required to protect undamaged finished surfaces during
interior repairs and material movement. Quantify by SF of
protected path/area.
0.00 SF $0.00 $0.00 $0.00
GEN-004 GEN DR — Detach & reset non-damaged fixtures
(toilets, sinks, light fixtures, outlet covers, cabinets)
Non-damaged fixtures must be detached and reset to
access damaged surfaces. Quantify each fixture present in
affected rooms.
0.00 EA $0.00 $0.00 $0.00
GEN-005 GEN PROJM — Project supervision / job-related
overhead (site management, monitoring logs)
Job-related overhead per Xactimate guidance — separate
line items for project managers and on-site supervision.
Not included in GC O&P markup or unit prices.
0.00 DAY $0.00 $0.00 $0.00
DMO-002 DMO DUMPF — Dump fees / disposal — not
bundled into removal line items
Verify carrier scope explicitly excludes dump/disposal fees.
Apply local landfill rates for 65.92 SQ of tear-off +
code-driven add-ons.
0.00 EA $0.00 $0.00 $0.00
FRM-001 FRM HURCL — Hurricane / wind clip installation at
rafter-to-top-plate
Conditional — verify AHJ amendment requires hurricane
clips when reroofing or when more than 50% of roof
framing is exposed.
0.00 EA $0.00 $0.00 $0.00
RFG-013 RFG ENHF — Enhanced fastening — 6-nail pattern
per IRC R905.2.6 (+65.92 SQ)
IRC R905.2.6 / Table R905.2.6.1 mandates 6 fasteners
per shingle in basic wind zones ≥110 mph (3-sec gust) and
on roofs with >4:12 pitch in many AHJs. Verify wind-speed
map for property address. Measured roof = 65.92 SQ.
65.92 SQ $0.00 $0.00 $0.00
GEN-006 GEN ORDLAW — Ordinance / Law
(Code-Upgrade) coverage review — Coverages A,
B, C
Verify policy declarations page for Ordinance or Law
endorsement and its limit. If code-driven items in this
supplement exceed the limit, flag in cover letter and advise
insured of potential out-of-pocket. See Ordinance/Law
page for analysis.
0.00 EA $0.00 $0.00 $0.00

-- 7 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 8 of 18
Recap — Tax, O&P, and Trade Summary
Totals Breakdown
Direct Supplement (before tax) $3,335.99
Sales Tax on Supplement $255.95
Direct Supplement RCV $3,547.92
O&P Base $44,107.79
Overhead (10%) $4,410.78
Profit (10%) $4,410.78
Carrier-Paid O&P (subtracted) $0.00
O&P Reconciliation $8,821.56
Additional RCV Requested $12,369.48
Revised RCV Requested $52,929.35
Trade Summary
Trade RCV Added
GEN $286.77
RFG $3,261.15
Methodology — Three-Trade Rule. Per PDF 05
(O&P Guidelines): a general contractor''s coordination
is reasonably necessary, and 10/10 GC O&P is
warranted, when three or more distinct trades are
involved on the job. Xactimate unit prices include
subcontractor overhead but EXCLUDE GC O&P; GC
O&P is added at the estimate level.
Math reconciliation: revised RCV = carrier current RCV + direct supplement RCV + O&P reconciliation. Deductible reported but not
re-applied. Carrier-paid O&P subtracted to avoid double-counting.
How this O&P math defends against denial. Three denial themes are anticipated and addressed in this packet: (1) "Xactimate already
includes O&P" — Xactware methodology excludes GC O&P from unit prices and requires it to be added at the estimate level; (2) "You''re not
acting as a GC" — supervision, scheduling, and insurance overhead exist regardless of subcontracting structure; (3) "O&P is only for large
jobs" — industry standard ties O&P to the three-trade threshold, not a dollar threshold.

-- 8 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 9 of 18
Ordinance / Law (Code-Upgrade) Coverage Analysis
Coverage Breakdown
Coverage A — Loss to undamaged portion $0.00
Coverage B — Demolition / debris removal (undamaged) $0.00
Coverage C — Increased cost of construction $20,833.60
Total code-driven RCV $20,833.60
Endorsement limit on file $70,761.00
Overage (out-of-pocket exposure) $0.00
Within limit? Yes
Code-Driven Line Items
• OL-001 — RFG DRIP — Drip edge at eaves and rakes —
recover into Coverage B (carrier struck through; required by
current code) ($1,841.92)
• OL-003 — RFG SHTHRN — Re-nail roof deck to current
AHJ fastening pattern (4/6-nail high-wind) ($858.41)
• RFG-101 — RFG PIPELD — Pipe jack / lead boot —
REPLACE (not D&R) — 3-flange lead jack,
manufacturer-spec (OKTU8X_APR26 item RFG_PJKL)
($560.82)
• OL-002 — RFG SHTHCD — Sheathing 1/2" CDX —
recover into Coverage B (payable when incurred; conditional
on tear-off decking inspection) ($15,379.47)
• GEN-101 — GEN PERMIT — Building permit — Jenks /
Tulsa County roof re-roof permit ($217.03)
• RFG-102 — RFG RVENT — Ridge ventilation — balanced
intake/exhaust per IRC R806.2 (replace mixed turtle/box
vents with continuous ridge vent + matching soffit intake)
($1,975.95)
• FRM-001 — FRM HURCL — Hurricane / wind clip
installation at rafter-to-top-plate ($0.00)
• RFG-013 — RFG ENHF — Enhanced fastening — 6-nail
pattern per IRC R905.2.6 (+65.92 SQ) ($0.00)
• GEN-006 — GEN ORDLAW — Ordinance / Law
(Code-Upgrade) coverage review — Coverages A, B, C
($0.00)
Endorsement Status: WITHIN LIMIT
Partial tear-off paid by carrier with code-driven full-replacement triggers in this supplement. If the AHJ enforces a damage-percentage rule,
demolition of the otherwise undamaged remainder belongs in Coverage B (see PDF 07).
Code-driven cost ($20,833.60) is within the declared Ordinance or Law limit ($70,761.00).
Reading the analysis. Coverage A pays for value lost when a code-mandated demolition removes the otherwise-undamaged portion of the
structure. Coverage B pays the cost of that demolition and debris removal. Coverage C — the most common — pays the increased cost of
construction needed to bring the property up to current code. Standard replacement-cost policies do not pay these costs without an
Ordinance or Law endorsement; verify the declarations page before relying on them.

-- 9 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 10 of 18
Code / Scope Support
IRC R905.2.8.5 — Drip edge at eaves and rake edges (Oklahoma amendment)
OKLAHOMA
A drip edge shall be provided at eaves and rake edges of shingle roofs. Adjacent pieces shall overlap a minimum of 2 inches. Drip
edges shall extend a minimum of 0.25 inch below sheathing and extend back on the roof a minimum of 2 inches.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.600993
IRC R905.1.2 — Ice barrier underlayment
OKLAHOMA
In areas where there has been a history of ice forming along the eaves, an ice barrier shall be installed. Many Oklahoma AHJs also
require self-adhering polymer-modified bitumen sheet at valleys and pitch changes per local amendment / manufacturer requirement.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601017
IRC R908.5 — Reinstallation of roof coverings — fastener-holding
OKLAHOMA
Roof coverings shall be installed in compliance with the manufacturer''s instructions. Existing sheathing that does not meet minimum
fastener-holding requirements must be replaced with code-compliant sheathing prior to installation of new roof covering.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601022
IRC R703.4 / R703.8 — Flashing required at roof-to-wall intersections
OKLAHOMA
Approved corrosion-resistant flashing shall be applied at intersections of dissimilar materials and at roof-to-wall intersections. Step
flashing must be integrated behind exterior wall covering, requiring detach & reset of cladding where present.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601028
IRC R806 — Attic ventilation — minimum net free area
OKLAHOMA
Enclosed attic and rafter spaces shall have cross ventilation with a minimum net free ventilating area of 1/150 of the area being vented,
or 1/300 when at least 40% but not more than 50% of required ventilating area is at least 3 ft above the eave/cornice vents. Existing
ventilation that does not meet this ratio must be upgraded as part of the reroofing scope.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601032

-- 10 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 11 of 18
IRC R905.2.6 — Asphalt shingle fastener pattern (6-nail enhanced fastening)
OKLAHOMA
Asphalt shingles shall be fastened in accordance with the manufacturer''s installation instructions, with a minimum of four fasteners per
strip shingle. Six fasteners are required in basic wind zones ≥110 mph (3-sec gust) and on roof slopes greater than the manufacturer''s
standard maximum. Many AHJs have amended this section for tornado/high-wind regions including Oklahoma.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601036
IRC R908 — Reroofing — repair, replacement and recover requirements
OKLAHOMA
Roof recover is not permitted where existing roof or roof covering is water-soaked or has deteriorated to the point that the existing roof
or roof covering is not adequate as a base for additional roofing. Where damaged area exceeds the AHJ threshold, full replacement is
required to obtain a permit. R908.3 governs recover; R908.5 requires deteriorated sheathing be replaced before reinstallation.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601040
IRC R703.10 — Wood siding / fiber-cement nailing pattern
OKLAHOMA
Wood and fiber-cement siding shall be installed in accordance with the manufacturer''s installation instructions and the fastener
schedule of Table R703.10.1 / R703.10.2. Replacement courses must match the original fastening pattern; detach & reset of intact
courses is required to integrate step flashing behind cladding at roof-to-wall intersections.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601043
IRC R905.2.5 — Re-nail roof deck to current fastening pattern when reroofing
OKLAHOMA
Where a roof covering is removed down to the deck (full tear-off), the existing sheathing fasteners must meet current code. AHJs
commonly require re-nailing the deck to the current 4-nail or 6-nail high-wind pattern as a condition of issuing a re-roof permit. Re-nail
labor is separate from new roof-covering installation and not bundled into the shingle install line.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601046
IRC R803.1 — Roof sheathing — minimum thickness and span
OKLAHOMA
Lumber and wood structural panel sheathing shall conform to the minimum thickness for the rafter spacing per Table R803.1. For
typical 24-inch o.c. framing, minimum is 7/16-inch OSB or 1/2-inch CDX plywood. Gaps between panels shall not exceed 1/8 inch.
Sheathing that does not meet minimum thickness, has gaps above 1/8 inch, or no longer holds fasteners adequately must be replaced
before new roof covering is installed.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601049

-- 11 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 12 of 18
IRC R806.2 — Balanced attic ventilation — intake and exhaust
OKLAHOMA
Ventilation openings shall be located to provide cross ventilation. Where the 1/300 ratio is used, at least 40% but not more than 50% of
required ventilating area must be in the upper portion (within 3 ft of ridge) AND a balanced intake must exist at the eaves/soffits. Mixed
exhaust types (ridge + box + turbine) on the same attic short-circuit airflow and violate balanced ventilation; carrier scopes that re-set
existing turtle/box vents instead of installing balanced ridge intake/exhaust may fail final inspection.
Source: https://www.ok.gov/oubcc/ · Retrieved: 2026-06-03T09:24:28.601053
ASTM D8257 / D226 — Synthetic underlayment specification
STANDARDS (ASTM)
ASTM D8257 governs synthetic polymer roof underlayment; ASTM D226 governs asphalt-saturated organic felt. Shingle manufacturers
require underlayment conforming to one of these standards as a warranty condition. Synthetic underlayments rated to the shingle
warranty term (typically 30 yr) carry a premium over basic felt and are not interchangeable with the lowest-cost felt at the same line-item
price.
Source: https://www.astm.org/ · Retrieved: 2026-06-03T09:24:28.601058
Mfr Install — Starter Course — Asphalt starter course at eaves and rakes
MANUFACTURER (GAF / OWENS CORNING / CERTAINTEED / ATLAS / TAMKO)
Manufacturer installation instructions require factory-made asphalt starter strip at eaves and rakes for warranty compliance. Field-cut
three-tab starter is not permitted under most laminated shingle warranties.
Source: https://www.gaf.com/en-us/document-library · Retrieved: 2026-06-03T09:24:28.601062
Mfr Install — Hip/Ridge Cap — Manufacturer-matched hip and ridge cap shingles
MANUFACTURER
Hip and ridge cap shingles must be manufacturer-matched to the field shingle. Field-cut three-tab cap voids most laminated-shingle
warranties.
Source: https://www.gaf.com/en-us/document-library · Retrieved: 2026-06-03T09:24:28.601065
Mfr Install — Pipe Boot / Lead Jack — Pipe-jack boot replacement, not D&R
MANUFACTURER (OATEY / PERMA-BOOT / LIFETIME TOOL)
Pipe-jack boots must be REPLACED (not detached & reset) when re-roofing. The EPDM/neoprene collar bonded to the field shingle
cannot be reused once shingles below it are removed. Where the loss involves hail-damaged collars or where the existing collar shows
UV-cracking, a 3-flange lead jack provides a longer service life and meets manufacturer install requirements for a full warranty system.
Source: https://www.oatey.com/professional/roofing · Retrieved: 2026-06-03T09:24:28.601069

-- 12 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 13 of 18
OneClick Code — Address-specific code-requirement data service
MULTI-STATE (US)
OneClick Code provides address-specific reports listing enforceable code line items, permit requirements, and the locally adopted
IRC/IBC edition + amendments. Recommended in PDF 07 (Building Code & Legal Compliance) as the primary code-data lookup.
Integrating the OneClick API enables the agent to retrieve, per loss address, which upgrades are enforced and which are not —
essential evidence against carrier ''code-not-enforced'' denials.
Source: https://www.oneclickcode.com/ · Retrieved: 2026-06-03T09:24:28.601072

-- 13 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 14 of 18
Photo Appendix
No supporting photos attached at submission time. Photos will be provided upon adjuster request or as part of the conditional
documentation packet.

-- 14 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 15 of 18
Photo Needed — Pending Documentation
The following items are listed in Section B (Conditional / Pending Documentation) and require photo evidence before they can
be moved to the Payable Total.
PHOTO NEEDED FOR decking gap ≥ 1/8" close-up with tape measurement
PHOTO NEEDED FOR rotted or delaminated decking panels (post-tear-off)
PHOTO NEEDED FOR attic-ventilation NFA calculation worksheet
PHOTO NEEDED FOR existing soffit intake measurement (per slope)
PHOTO NEEDED FOR DOL-date temporary tarp invoice / receipt
PHOTO NEEDED FOR Jenks / Tulsa County roof permit receipt / application
PHOTO NEEDED FOR hail-strike density per slope (test square photos)
PHOTO NEEDED FOR drip edge missing at eaves and rakes (close-up)
PHOTO NEEDED FOR existing pipe-boot deterioration / collar UV-cracking

-- 15 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 16 of 18
PHOTO NEEDED FOR existing fascia condition at eaves and rakes
PHOTO NEEDED FOR EagleView pitch diagram confirming the steep-charge area
PHOTO NEEDED FOR confirmation of existing gutter style/color/material on each elevation — overview photo
of each gutter run with measurement tape showing profile and confirmed material (aluminum vs steel vs
copper) and finish (mill / painted / Kynar)
PHOTO NEEDED FOR existing gutter color sample / paint chip
PHOTO NEEDED FOR Ridge ventilation — balanced intake/exhaust per IRC R806.2 (replace mixed turtle/box
vents with continuous ridge vent + matching soffit intake) — see line RFG-102 (RFG RVENT).
PHOTO NEEDED FOR Emergency tarp / temporary repair at DOL — see line RFG-103 (RFG TARP).
PHOTO NEEDED FOR Paint fascia / color-match where drip edge installs — see line PNT-101 (PNT FAS).
PHOTO NEEDED FOR Hail-strike test-square density evidence (per slope) — see line RFG-104 (RFG TS).
PHOTO NEEDED FOR Gutter system verification + color match — confirm style/material/finish on each
elevation — see line GTR-101 (GTR VERIFY).
PHOTO NEEDED FOR Aluminum color match upcharge — 5% to 10% premium for non-stock color — see line
GTR-102 (GTR COLOR).
PHOTO NEEDED FOR Gutter detach & reset (or R&R) at eaves where damaged or required for roofing tie-in —
see line GTR-001 (GTR D&R).

-- 16 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 17 of 18
PHOTO NEEDED FOR Interior drywall / paint / texture — repair where storm-related leak occurred — see line
INT-001 (DRY 1/2).

-- 17 of 18 --

Maxx Roofing & Construction LLC · maxxroofing.com · Claim 600-1327756 · Page 18 of 18
Final QA Statement
All items listed in Section A (Included in Payable Supplement Total) are supported by at least one of: carrier-scope quantity
mismatch, measurement report, official code citation, manufacturer installation requirement, or field photo. Items lacking
adequate proof at the time of submission have been moved to Section B (Conditional / Pending Documentation) and to the
red PHOTO NEEDED FOR … appendix. They are not included in the requested Additional RCV or Revised RCV.
This packet does not waive any policy term, sublimit, deductible, or coverage decision. Approval, partial approval, denial, or request for
re-inspection remains with the carrier and adjuster of record.
Prepared by Maxx Roofing & Construction LLC
maxxroofing.com · 2026-06-03

-- 18 of 18 --

', 'contractor', 1783850048, '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2/bea88099-7f03-4e02-b540-0a1bfcf0f255-9cfd3eb7-badf-4f1b-8daa-4cd8f727d767.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('64d07d23-2c4a-4c85-b987-b89dda8d81e5', 'fce8808d-3ac2-45ef-98eb-4fb4535426e8', 'carrier_response_letter', 'fce8808d-3ac2-45ef-98eb-4fb4535426e8/carrier_response_letter.pdf', 1781044016, 'fce8808d-3ac2-45ef-98eb-4fb4535426e8/carrier_response_letter.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('e7925ca3-554e-4d07-a2dd-842ffe77efa9', 'fce8808d-3ac2-45ef-98eb-4fb4535426e8', 'supplement_justification', 'fce8808d-3ac2-45ef-98eb-4fb4535426e8/supplement_justification.pdf', 1781044016, 'fce8808d-3ac2-45ef-98eb-4fb4535426e8/supplement_justification.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('0177a581-e1ea-47c9-8587-4298911da8eb', 'fce8808d-3ac2-45ef-98eb-4fb4535426e8', 'code_analysis', 'fce8808d-3ac2-45ef-98eb-4fb4535426e8/code_analysis.pdf', 1781044016, 'fce8808d-3ac2-45ef-98eb-4fb4535426e8/code_analysis.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('e38087c2-5270-4c5c-a8ce-7dbce46368cb', 'fce8808d-3ac2-45ef-98eb-4fb4535426e8', 'manufacturer_compliance', 'fce8808d-3ac2-45ef-98eb-4fb4535426e8/manufacturer_compliance.pdf', 1781044016, 'fce8808d-3ac2-45ef-98eb-4fb4535426e8/manufacturer_compliance.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('c95c9428-45d8-4e95-8b26-3df1a051a7e7', 'fce8808d-3ac2-45ef-98eb-4fb4535426e8', 'scope_variance', 'fce8808d-3ac2-45ef-98eb-4fb4535426e8/scope_variance.pdf', 1781044016, 'fce8808d-3ac2-45ef-98eb-4fb4535426e8/scope_variance.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('981aaa44-1991-4913-8c15-505ff32dc30a', 'fce8808d-3ac2-45ef-98eb-4fb4535426e8', 'executive_summary', 'fce8808d-3ac2-45ef-98eb-4fb4535426e8/executive_summary.pdf', 1781044016, 'fce8808d-3ac2-45ef-98eb-4fb4535426e8/executive_summary.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('ce44ed55-0c74-4b21-a11e-36a904f5dd9b', 'fce8808d-3ac2-45ef-98eb-4fb4535426e8', 'full_package', 'fce8808d-3ac2-45ef-98eb-4fb4535426e8/full_package.pdf', 1781044016, 'fce8808d-3ac2-45ef-98eb-4fb4535426e8/full_package.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('f0cddaa0-8642-45b2-a47f-4dd98656d783', 'd090c119-e99f-495f-973f-ec46192b6d6a', 'carrier_response_letter', 'd090c119-e99f-495f-973f-ec46192b6d6a/carrier_response_letter.pdf', 1781044107, 'd090c119-e99f-495f-973f-ec46192b6d6a/carrier_response_letter.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('2b14a44f-ebc9-468c-9a2d-ac30bd16c182', 'd090c119-e99f-495f-973f-ec46192b6d6a', 'supplement_justification', 'd090c119-e99f-495f-973f-ec46192b6d6a/supplement_justification.pdf', 1781044107, 'd090c119-e99f-495f-973f-ec46192b6d6a/supplement_justification.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('103ce243-cb78-4965-9809-e50fbb5735f3', 'd090c119-e99f-495f-973f-ec46192b6d6a', 'code_analysis', 'd090c119-e99f-495f-973f-ec46192b6d6a/code_analysis.pdf', 1781044107, 'd090c119-e99f-495f-973f-ec46192b6d6a/code_analysis.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('da2134cf-6e25-4a35-af44-8fb21379a9f4', 'd090c119-e99f-495f-973f-ec46192b6d6a', 'manufacturer_compliance', 'd090c119-e99f-495f-973f-ec46192b6d6a/manufacturer_compliance.pdf', 1781044107, 'd090c119-e99f-495f-973f-ec46192b6d6a/manufacturer_compliance.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('22463288-a5a8-45ff-88a7-80d9a9979dd6', 'd090c119-e99f-495f-973f-ec46192b6d6a', 'scope_variance', 'd090c119-e99f-495f-973f-ec46192b6d6a/scope_variance.pdf', 1781044107, 'd090c119-e99f-495f-973f-ec46192b6d6a/scope_variance.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('2fbc5b75-e081-4dfa-983e-1c62be9394b2', 'd090c119-e99f-495f-973f-ec46192b6d6a', 'executive_summary', 'd090c119-e99f-495f-973f-ec46192b6d6a/executive_summary.pdf', 1781044107, 'd090c119-e99f-495f-973f-ec46192b6d6a/executive_summary.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('a8d8aef3-dc09-4b1d-9a32-6bad10923ed8', 'd090c119-e99f-495f-973f-ec46192b6d6a', 'full_package', 'd090c119-e99f-495f-973f-ec46192b6d6a/full_package.pdf', 1781044107, 'd090c119-e99f-495f-973f-ec46192b6d6a/full_package.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('e3286598-3e1c-410c-9b6c-33d49c6044dd', 'e6b83250-878c-4659-b566-5c4d7a0d0a09', 'carrier_response_letter', 'e6b83250-878c-4659-b566-5c4d7a0d0a09/carrier_response_letter.pdf', 1781044352, 'e6b83250-878c-4659-b566-5c4d7a0d0a09/carrier_response_letter.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('4fa62b1f-f9af-4fe1-a174-a49078654ddc', 'e6b83250-878c-4659-b566-5c4d7a0d0a09', 'supplement_justification', 'e6b83250-878c-4659-b566-5c4d7a0d0a09/supplement_justification.pdf', 1781044352, 'e6b83250-878c-4659-b566-5c4d7a0d0a09/supplement_justification.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('f4019e6a-6a9c-4140-92ef-06dc8a242e1f', 'e6b83250-878c-4659-b566-5c4d7a0d0a09', 'code_analysis', 'e6b83250-878c-4659-b566-5c4d7a0d0a09/code_analysis.pdf', 1781044352, 'e6b83250-878c-4659-b566-5c4d7a0d0a09/code_analysis.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('96431dfb-014f-4238-9d86-a45980058bda', 'e6b83250-878c-4659-b566-5c4d7a0d0a09', 'manufacturer_compliance', 'e6b83250-878c-4659-b566-5c4d7a0d0a09/manufacturer_compliance.pdf', 1781044352, 'e6b83250-878c-4659-b566-5c4d7a0d0a09/manufacturer_compliance.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('2cc0c4c2-75cb-4581-914d-0d9445ed03e9', 'e6b83250-878c-4659-b566-5c4d7a0d0a09', 'scope_variance', 'e6b83250-878c-4659-b566-5c4d7a0d0a09/scope_variance.pdf', 1781044352, 'e6b83250-878c-4659-b566-5c4d7a0d0a09/scope_variance.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('f1844af3-36e0-48ba-a119-8934cea8aca1', 'e6b83250-878c-4659-b566-5c4d7a0d0a09', 'executive_summary', 'e6b83250-878c-4659-b566-5c4d7a0d0a09/executive_summary.pdf', 1781044352, 'e6b83250-878c-4659-b566-5c4d7a0d0a09/executive_summary.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('3589b18c-eb90-4534-a8c5-18655617738c', 'e6b83250-878c-4659-b566-5c4d7a0d0a09', 'full_package', 'e6b83250-878c-4659-b566-5c4d7a0d0a09/full_package.pdf', 1781044353, 'e6b83250-878c-4659-b566-5c4d7a0d0a09/full_package.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('ae697bd4-a183-4d42-afd4-c0cf6f60a4f7', 'e219a6ae-aca8-4490-a36a-d1e9b1df616b', 'carrier_response_letter', 'e219a6ae-aca8-4490-a36a-d1e9b1df616b/carrier_response_letter.pdf', 1781044604, 'e219a6ae-aca8-4490-a36a-d1e9b1df616b/carrier_response_letter.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('8a072671-265c-4d3f-9469-b4e8e27838e0', 'e219a6ae-aca8-4490-a36a-d1e9b1df616b', 'supplement_justification', 'e219a6ae-aca8-4490-a36a-d1e9b1df616b/supplement_justification.pdf', 1781044604, 'e219a6ae-aca8-4490-a36a-d1e9b1df616b/supplement_justification.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('d84b4141-8b19-42de-8d2b-bf88ee4e1d5f', 'e219a6ae-aca8-4490-a36a-d1e9b1df616b', 'code_analysis', 'e219a6ae-aca8-4490-a36a-d1e9b1df616b/code_analysis.pdf', 1781044604, 'e219a6ae-aca8-4490-a36a-d1e9b1df616b/code_analysis.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('9da5cd84-bbaf-4e38-8c9a-63c9a59bfad5', 'e219a6ae-aca8-4490-a36a-d1e9b1df616b', 'manufacturer_compliance', 'e219a6ae-aca8-4490-a36a-d1e9b1df616b/manufacturer_compliance.pdf', 1781044604, 'e219a6ae-aca8-4490-a36a-d1e9b1df616b/manufacturer_compliance.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('4de08c88-8a94-46ac-86aa-09cf50e9d655', 'e219a6ae-aca8-4490-a36a-d1e9b1df616b', 'scope_variance', 'e219a6ae-aca8-4490-a36a-d1e9b1df616b/scope_variance.pdf', 1781044604, 'e219a6ae-aca8-4490-a36a-d1e9b1df616b/scope_variance.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('32245afe-1aec-4100-b208-8728c187ce09', 'e219a6ae-aca8-4490-a36a-d1e9b1df616b', 'executive_summary', 'e219a6ae-aca8-4490-a36a-d1e9b1df616b/executive_summary.pdf', 1781044604, 'e219a6ae-aca8-4490-a36a-d1e9b1df616b/executive_summary.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('38620b6f-2778-4c58-b312-68b8fd55654c', 'e219a6ae-aca8-4490-a36a-d1e9b1df616b', 'full_package', 'e219a6ae-aca8-4490-a36a-d1e9b1df616b/full_package.pdf', 1781044604, 'e219a6ae-aca8-4490-a36a-d1e9b1df616b/full_package.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('37d4b9bc-b3c5-4adb-9c19-181eee1c3ea7', 'f66ba494-ea43-42d9-a0eb-07fcdcdba950', 'carrier_response_letter', 'f66ba494-ea43-42d9-a0eb-07fcdcdba950/carrier_response_letter.pdf', 1781044692, 'f66ba494-ea43-42d9-a0eb-07fcdcdba950/carrier_response_letter.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('7b448118-d1f3-4ddc-a77a-3aa96c739b6d', 'f66ba494-ea43-42d9-a0eb-07fcdcdba950', 'supplement_justification', 'f66ba494-ea43-42d9-a0eb-07fcdcdba950/supplement_justification.pdf', 1781044692, 'f66ba494-ea43-42d9-a0eb-07fcdcdba950/supplement_justification.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('79b242b1-0b53-4ed4-8fa1-9bb321037d06', 'f66ba494-ea43-42d9-a0eb-07fcdcdba950', 'code_analysis', 'f66ba494-ea43-42d9-a0eb-07fcdcdba950/code_analysis.pdf', 1781044692, 'f66ba494-ea43-42d9-a0eb-07fcdcdba950/code_analysis.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('206046a1-93be-4878-a9c5-08787596a1d9', 'f66ba494-ea43-42d9-a0eb-07fcdcdba950', 'manufacturer_compliance', 'f66ba494-ea43-42d9-a0eb-07fcdcdba950/manufacturer_compliance.pdf', 1781044692, 'f66ba494-ea43-42d9-a0eb-07fcdcdba950/manufacturer_compliance.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('789e3efa-a2db-42cf-a4df-c83d813ce635', 'f66ba494-ea43-42d9-a0eb-07fcdcdba950', 'scope_variance', 'f66ba494-ea43-42d9-a0eb-07fcdcdba950/scope_variance.pdf', 1781044692, 'f66ba494-ea43-42d9-a0eb-07fcdcdba950/scope_variance.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('7fa53acd-c91f-496f-ad2d-4e29e275fd1e', 'f66ba494-ea43-42d9-a0eb-07fcdcdba950', 'executive_summary', 'f66ba494-ea43-42d9-a0eb-07fcdcdba950/executive_summary.pdf', 1781044692, 'f66ba494-ea43-42d9-a0eb-07fcdcdba950/executive_summary.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('3529618a-9bc5-4a8c-8d6e-db4b4b49d2f2', 'f66ba494-ea43-42d9-a0eb-07fcdcdba950', 'full_package', 'f66ba494-ea43-42d9-a0eb-07fcdcdba950/full_package.pdf', 1781044692, 'f66ba494-ea43-42d9-a0eb-07fcdcdba950/full_package.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('622134c5-4320-432f-aa27-e8819a11fb73', 'd7549678-20fd-42d0-a7a2-2ff30bdfe141', 'carrier_response_letter', 'd7549678-20fd-42d0-a7a2-2ff30bdfe141/carrier_response_letter.pdf', 1783849695, 'd7549678-20fd-42d0-a7a2-2ff30bdfe141/carrier_response_letter.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('52b34d4f-fa14-40fd-821f-4ac2202d78c5', 'd7549678-20fd-42d0-a7a2-2ff30bdfe141', 'supplement_justification', 'd7549678-20fd-42d0-a7a2-2ff30bdfe141/supplement_justification.pdf', 1783849695, 'd7549678-20fd-42d0-a7a2-2ff30bdfe141/supplement_justification.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('90e5f2c2-5eba-4802-9d12-f600cfea5a93', 'd7549678-20fd-42d0-a7a2-2ff30bdfe141', 'code_analysis', 'd7549678-20fd-42d0-a7a2-2ff30bdfe141/code_analysis.pdf', 1783849695, 'd7549678-20fd-42d0-a7a2-2ff30bdfe141/code_analysis.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('c6e2d924-0cb2-4f68-97e3-b505e0d39740', 'd7549678-20fd-42d0-a7a2-2ff30bdfe141', 'manufacturer_compliance', 'd7549678-20fd-42d0-a7a2-2ff30bdfe141/manufacturer_compliance.pdf', 1783849695, 'd7549678-20fd-42d0-a7a2-2ff30bdfe141/manufacturer_compliance.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('cd4b3eac-a756-4ed8-9969-e7ea2400ef99', 'd7549678-20fd-42d0-a7a2-2ff30bdfe141', 'scope_variance', 'd7549678-20fd-42d0-a7a2-2ff30bdfe141/scope_variance.pdf', 1783849695, 'd7549678-20fd-42d0-a7a2-2ff30bdfe141/scope_variance.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('c7387792-9b57-4508-ad2f-c5bea5e5a2e8', 'd7549678-20fd-42d0-a7a2-2ff30bdfe141', 'executive_summary', 'd7549678-20fd-42d0-a7a2-2ff30bdfe141/executive_summary.pdf', 1783849695, 'd7549678-20fd-42d0-a7a2-2ff30bdfe141/executive_summary.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('9aa19b8c-110f-4040-891f-83cc0d6341c8', 'd7549678-20fd-42d0-a7a2-2ff30bdfe141', 'full_package', 'd7549678-20fd-42d0-a7a2-2ff30bdfe141/full_package.pdf', 1783849695, 'd7549678-20fd-42d0-a7a2-2ff30bdfe141/full_package.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('46958cc3-3f04-462e-a21b-36162a288bbc', 'bc5fcbd5-e674-4523-9d97-509bea219190', 'carrier_response_letter', 'bc5fcbd5-e674-4523-9d97-509bea219190/carrier_response_letter.pdf', 1783850026, 'bc5fcbd5-e674-4523-9d97-509bea219190/carrier_response_letter.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('6438e8f5-52fb-454f-a31c-640bb850b153', 'bc5fcbd5-e674-4523-9d97-509bea219190', 'supplement_justification', 'bc5fcbd5-e674-4523-9d97-509bea219190/supplement_justification.pdf', 1783850026, 'bc5fcbd5-e674-4523-9d97-509bea219190/supplement_justification.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('63bc6487-9fb6-4b2d-acf1-a1c0061f6168', 'bc5fcbd5-e674-4523-9d97-509bea219190', 'code_analysis', 'bc5fcbd5-e674-4523-9d97-509bea219190/code_analysis.pdf', 1783850026, 'bc5fcbd5-e674-4523-9d97-509bea219190/code_analysis.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('0ed2e208-5f71-4fa8-8d68-338736b790bc', 'bc5fcbd5-e674-4523-9d97-509bea219190', 'manufacturer_compliance', 'bc5fcbd5-e674-4523-9d97-509bea219190/manufacturer_compliance.pdf', 1783850026, 'bc5fcbd5-e674-4523-9d97-509bea219190/manufacturer_compliance.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('a9b5bb51-758f-4cf1-8cd0-413d73dfd89b', 'bc5fcbd5-e674-4523-9d97-509bea219190', 'scope_variance', 'bc5fcbd5-e674-4523-9d97-509bea219190/scope_variance.pdf', 1783850026, 'bc5fcbd5-e674-4523-9d97-509bea219190/scope_variance.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('3b9c6123-0a3d-45f9-8069-c49689129c67', 'bc5fcbd5-e674-4523-9d97-509bea219190', 'executive_summary', 'bc5fcbd5-e674-4523-9d97-509bea219190/executive_summary.pdf', 1783850026, 'bc5fcbd5-e674-4523-9d97-509bea219190/executive_summary.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('9b0fdb12-4aa9-4ca9-b034-b104cbba3b16', 'bc5fcbd5-e674-4523-9d97-509bea219190', 'full_package', 'bc5fcbd5-e674-4523-9d97-509bea219190/full_package.pdf', 1783850026, 'bc5fcbd5-e674-4523-9d97-509bea219190/full_package.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('c1d63308-4f9d-4a5d-b3ce-323110211f0b', '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2', 'carrier_response_letter', '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2/carrier_response_letter.pdf', 1783850050, '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2/carrier_response_letter.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('f090ed85-b85d-416c-a1ed-37b3c4d0ff40', '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2', 'supplement_justification', '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2/supplement_justification.pdf', 1783850050, '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2/supplement_justification.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('8b643b3c-aaa7-44a2-90c8-45353668f32d', '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2', 'code_analysis', '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2/code_analysis.pdf', 1783850050, '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2/code_analysis.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('6fae49d6-a221-40e1-8697-b1bb3e90e0a6', '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2', 'manufacturer_compliance', '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2/manufacturer_compliance.pdf', 1783850050, '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2/manufacturer_compliance.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('eb24c962-3e84-4057-8703-8f1e440a01f7', '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2', 'scope_variance', '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2/scope_variance.pdf', 1783850050, '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2/scope_variance.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('218de155-41a3-4c83-aad3-c2c894ecbe84', '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2', 'executive_summary', '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2/executive_summary.pdf', 1783850050, '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2/executive_summary.pdf') ON CONFLICT (id) DO NOTHING;
INSERT INTO claim_defense_outputs (id, package_id, report_kind, file_path, created_at, storage_path) VALUES ('175d082c-13d1-4bbe-80da-d87ea148f6c7', '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2', 'full_package', '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2/full_package.pdf', 1783850050, '16cf4c6f-aa29-485d-8cbf-5d57b285f5d2/full_package.pdf') ON CONFLICT (id) DO NOTHING;
