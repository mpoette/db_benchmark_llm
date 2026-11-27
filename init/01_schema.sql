-- Schéma du benchmark, extrait le 2026-11-27
SET client_encoding = 'UTF8';

CREATE TABLE public.vignettes (
    vignette_id SERIAL NOT NULL,
    texte_vignette character varying NOT NULL,
    CONSTRAINT vignettes_pkey PRIMARY KEY (vignette_id)
);

CREATE TABLE public.tag (
    tag_id SERIAL NOT NULL,
    tag_label character varying(100) NOT NULL,
    CONSTRAINT tag_pkey PRIMARY KEY (tag_id),
    CONSTRAINT tag_tag_label_key UNIQUE (tag_label)
);

CREATE TABLE public.references_reco (
    ref_id SERIAL NOT NULL,
    titre_reco character varying(500),
    page character varying(50),
    reference character varying(100),
    outcome character varying(500),
    grade character varying(50),
    negativite boolean,
    CONSTRAINT references_reco_pkey PRIMARY KEY (ref_id)
);

CREATE TABLE public.questions_simples (
    qs_id SERIAL NOT NULL,
    vignette_id integer,
    qcm_id character varying(50),
    texte_question character varying NOT NULL,
    CONSTRAINT questions_simples_pkey PRIMARY KEY (qs_id)
);

CREATE TABLE public.questions_complexes (
    qs_id SERIAL NOT NULL,
    vignette_id integer NOT NULL,
    qcm_id character varying(50),
    texte_question character varying NOT NULL,
    CONSTRAINT questions_complexes_pkey PRIMARY KEY (qs_id)
);

CREATE TABLE public.reponses_simples (
    rs_id SERIAL NOT NULL,
    question_id integer NOT NULL,
    reponse_qroc character varying,
    reponse_bool smallint,
    degre_confiance real,
    CONSTRAINT reponses_simples_pkey PRIMARY KEY (rs_id),
    CONSTRAINT reponses_simples_reponse_bool_check CHECK ((reponse_bool = ANY (ARRAY[0, 1])))
);

CREATE TABLE public.reponses_complexes (
    rs_id SERIAL NOT NULL,
    question_id integer NOT NULL,
    reponse character varying NOT NULL,
    justification character varying,
    degre_confiance real,
    CONSTRAINT reponses_complexes_pkey PRIMARY KEY (rs_id)
);

CREATE TABLE public.reponse_simple_reference (
    rs_id integer NOT NULL,
    ref_id integer NOT NULL,
    CONSTRAINT reponse_simple_reference_pkey PRIMARY KEY (rs_id, ref_id)
);

CREATE TABLE public.reponse_complexe_reference (
    rs_id integer NOT NULL,
    ref_id integer NOT NULL,
    CONSTRAINT reponse_complexe_reference_pkey PRIMARY KEY (rs_id, ref_id)
);

CREATE TABLE public.tag_vignette (
    tag_vignette_id SERIAL NOT NULL,
    vignette_id integer NOT NULL,
    tag_id integer NOT NULL,
    CONSTRAINT tag_vignette_pkey PRIMARY KEY (tag_vignette_id),
    CONSTRAINT tag_vignette_vignette_id_tag_id_key UNIQUE (vignette_id, tag_id)
);

CREATE TABLE public.tag_question_simple (
    tag_question_id SERIAL NOT NULL,
    qs_id integer NOT NULL,
    tag_id integer NOT NULL,
    CONSTRAINT tag_question_simple_pkey PRIMARY KEY (tag_question_id),
    CONSTRAINT tag_question_simple_qs_id_tag_id_key UNIQUE (qs_id, tag_id)
);

CREATE TABLE public.tag_question_complexe (
    tag_question_id SERIAL NOT NULL,
    qs_id integer NOT NULL,
    tag_id integer NOT NULL,
    CONSTRAINT tag_question_complexe_pkey PRIMARY KEY (tag_question_id),
    CONSTRAINT tag_question_complexe_qs_id_tag_id_key UNIQUE (qs_id, tag_id)
);

-- Clés étrangères (ajoutées après la création de toutes les tables)
ALTER TABLE public.questions_simples ADD CONSTRAINT questions_simples_vignette_id_fkey FOREIGN KEY (vignette_id) REFERENCES vignettes(vignette_id) ON DELETE SET NULL;
ALTER TABLE public.questions_complexes ADD CONSTRAINT questions_complexes_vignette_id_fkey FOREIGN KEY (vignette_id) REFERENCES vignettes(vignette_id) ON DELETE CASCADE;
ALTER TABLE public.reponses_simples ADD CONSTRAINT reponses_simples_question_id_fkey FOREIGN KEY (question_id) REFERENCES questions_simples(qs_id) ON DELETE CASCADE;
ALTER TABLE public.reponses_complexes ADD CONSTRAINT reponses_complexes_question_id_fkey FOREIGN KEY (question_id) REFERENCES questions_complexes(qs_id) ON DELETE CASCADE;
ALTER TABLE public.reponse_simple_reference ADD CONSTRAINT reponse_simple_reference_ref_id_fkey FOREIGN KEY (ref_id) REFERENCES references_reco(ref_id) ON DELETE CASCADE;
ALTER TABLE public.reponse_simple_reference ADD CONSTRAINT reponse_simple_reference_rs_id_fkey FOREIGN KEY (rs_id) REFERENCES reponses_simples(rs_id) ON DELETE CASCADE;
ALTER TABLE public.reponse_complexe_reference ADD CONSTRAINT reponse_complexe_reference_ref_id_fkey FOREIGN KEY (ref_id) REFERENCES references_reco(ref_id) ON DELETE CASCADE;
ALTER TABLE public.reponse_complexe_reference ADD CONSTRAINT reponse_complexe_reference_rs_id_fkey FOREIGN KEY (rs_id) REFERENCES reponses_complexes(rs_id) ON DELETE CASCADE;
ALTER TABLE public.tag_vignette ADD CONSTRAINT tag_vignette_tag_id_fkey FOREIGN KEY (tag_id) REFERENCES tag(tag_id) ON DELETE CASCADE;
ALTER TABLE public.tag_vignette ADD CONSTRAINT tag_vignette_vignette_id_fkey FOREIGN KEY (vignette_id) REFERENCES vignettes(vignette_id) ON DELETE CASCADE;
ALTER TABLE public.tag_question_simple ADD CONSTRAINT tag_question_simple_qs_id_fkey FOREIGN KEY (qs_id) REFERENCES questions_simples(qs_id) ON DELETE CASCADE;
ALTER TABLE public.tag_question_simple ADD CONSTRAINT tag_question_simple_tag_id_fkey FOREIGN KEY (tag_id) REFERENCES tag(tag_id) ON DELETE CASCADE;
ALTER TABLE public.tag_question_complexe ADD CONSTRAINT tag_question_complexe_qs_id_fkey FOREIGN KEY (qs_id) REFERENCES questions_complexes(qs_id) ON DELETE CASCADE;
ALTER TABLE public.tag_question_complexe ADD CONSTRAINT tag_question_complexe_tag_id_fkey FOREIGN KEY (tag_id) REFERENCES tag(tag_id) ON DELETE CASCADE;
