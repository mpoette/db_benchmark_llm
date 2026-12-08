-- Chargement des données (ordre : tables parentes d'abord)
SET client_encoding = 'UTF8';
COPY public.vignettes (vignette_id, texte_vignette) FROM '/docker-entrypoint-initdb.d/data/vignettes.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY public.tag (tag_id, tag_label) FROM '/docker-entrypoint-initdb.d/data/tag.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY public.references_reco (ref_id, titre_reco, page, reference, outcome, grade, negativite) FROM '/docker-entrypoint-initdb.d/data/references_reco.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY public.questions (question_id, vignette_id, qcm_id, response_type, texte_question) FROM '/docker-entrypoint-initdb.d/data/questions.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY public.reponses (reponse_id, question_id, reponse_bool, reponse_qroc, reponse_text, justification, degre_confiance) FROM '/docker-entrypoint-initdb.d/data/reponses.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY public.reponse_reference (reponse_id, ref_id) FROM '/docker-entrypoint-initdb.d/data/reponse_reference.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY public.tag_vignette (tag_vignette_id, vignette_id, tag_id) FROM '/docker-entrypoint-initdb.d/data/tag_vignette.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY public.tag_question (tag_question_id, question_id, tag_id) FROM '/docker-entrypoint-initdb.d/data/tag_question.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
