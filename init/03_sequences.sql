-- Recalage des compteurs d'ID après chargement
SELECT setval(pg_get_serial_sequence('public.vignettes', 'vignette_id'), COALESCE((SELECT MAX(vignette_id) FROM public.vignettes), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('public.tag', 'tag_id'), COALESCE((SELECT MAX(tag_id) FROM public.tag), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('public.references_reco', 'ref_id'), COALESCE((SELECT MAX(ref_id) FROM public.references_reco), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('public.questions', 'question_id'), COALESCE((SELECT MAX(question_id) FROM public.questions), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('public.reponses', 'reponse_id'), COALESCE((SELECT MAX(reponse_id) FROM public.reponses), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('public.tag_vignette', 'tag_vignette_id'), COALESCE((SELECT MAX(tag_vignette_id) FROM public.tag_vignette), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('public.tag_question', 'tag_question_id'), COALESCE((SELECT MAX(tag_question_id) FROM public.tag_question), 0) + 1, false);
