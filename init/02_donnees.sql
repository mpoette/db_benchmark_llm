-- Chargement des données (ordre : tables parentes d'abord)
SET client_encoding = 'UTF8';
COPY public.vignettes (vignette_id, texte_vignette) FROM '/docker-entrypoint-initdb.d/data/vignettes.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY public.tag (tag_id, tag_label) FROM '/docker-entrypoint-initdb.d/data/tag.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY public.references_reco (ref_id, titre_reco, page, reference, outcome, grade, negativite) FROM '/docker-entrypoint-initdb.d/data/references_reco.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY public.questions_simples (qs_id, vignette_id, qcm_id, texte_question) FROM '/docker-entrypoint-initdb.d/data/questions_simples.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY public.questions_complexes (qs_id, vignette_id, qcm_id, texte_question) FROM '/docker-entrypoint-initdb.d/data/questions_complexes.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY public.reponses_simples (rs_id, question_id, reponse_qroc, reponse_bool, degre_confiance) FROM '/docker-entrypoint-initdb.d/data/reponses_simples.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY public.reponses_complexes (rs_id, question_id, reponse, justification, degre_confiance) FROM '/docker-entrypoint-initdb.d/data/reponses_complexes.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY public.reponse_simple_reference (rs_id, ref_id) FROM '/docker-entrypoint-initdb.d/data/reponse_simple_reference.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY public.reponse_complexe_reference (rs_id, ref_id) FROM '/docker-entrypoint-initdb.d/data/reponse_complexe_reference.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY public.tag_vignette (tag_vignette_id, vignette_id, tag_id) FROM '/docker-entrypoint-initdb.d/data/tag_vignette.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY public.tag_question_simple (tag_question_id, qs_id, tag_id) FROM '/docker-entrypoint-initdb.d/data/tag_question_simple.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY public.tag_question_complexe (tag_question_id, qs_id, tag_id) FROM '/docker-entrypoint-initdb.d/data/tag_question_complexe.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
