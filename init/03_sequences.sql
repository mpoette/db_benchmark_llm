-- Recalage des compteurs d'ID après chargement
SELECT setval(pg_get_serial_sequence('public.vignettes', 'vignette_id'), COALESCE((SELECT MAX(vignette_id) FROM public.vignettes), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('public.tag', 'tag_id'), COALESCE((SELECT MAX(tag_id) FROM public.tag), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('public.references_reco', 'ref_id'), COALESCE((SELECT MAX(ref_id) FROM public.references_reco), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('public.questions_simples', 'qs_id'), COALESCE((SELECT MAX(qs_id) FROM public.questions_simples), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('public.questions_complexes', 'qs_id'), COALESCE((SELECT MAX(qs_id) FROM public.questions_complexes), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('public.reponses_simples', 'rs_id'), COALESCE((SELECT MAX(rs_id) FROM public.reponses_simples), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('public.reponses_complexes', 'rs_id'), COALESCE((SELECT MAX(rs_id) FROM public.reponses_complexes), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('public.tag_vignette', 'tag_vignette_id'), COALESCE((SELECT MAX(tag_vignette_id) FROM public.tag_vignette), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('public.tag_question_simple', 'tag_question_id'), COALESCE((SELECT MAX(tag_question_id) FROM public.tag_question_simple), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('public.tag_question_complexe', 'tag_question_id'), COALESCE((SELECT MAX(tag_question_id) FROM public.tag_question_complexe), 0) + 1, false);
