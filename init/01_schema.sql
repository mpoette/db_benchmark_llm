-- Schéma du benchmark, version 8 tables (questions simples et complexes fusionnées)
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

CREATE TABLE public.questions (
    question_id SERIAL NOT NULL,
    vignette_id integer,
    qcm_id character varying(50),
    response_type character varying(10) NOT NULL,
    texte_question character varying NOT NULL,
    CONSTRAINT questions_pkey PRIMARY KEY (question_id),
    CONSTRAINT questions_response_type_check CHECK ((response_type = ANY (ARRAY['text'::character varying, 'bool'::character varying, 'qroc'::character varying])))
);

CREATE TABLE public.reponses (
    reponse_id SERIAL NOT NULL,
    question_id integer NOT NULL,
    reponse_bool smallint,
    reponse_qroc character varying,
    reponse_text character varying,
    justification character varying,
    degre_confiance real,
    CONSTRAINT reponses_pkey PRIMARY KEY (reponse_id),
    CONSTRAINT reponses_reponse_bool_check CHECK ((reponse_bool = ANY (ARRAY[0, 1]))),
    CONSTRAINT reponses_une_valeur_check CHECK ((num_nonnulls(reponse_bool, reponse_qroc, reponse_text) = 1))
);

CREATE TABLE public.reponse_reference (
    reponse_id integer NOT NULL,
    ref_id integer NOT NULL,
    CONSTRAINT reponse_reference_pkey PRIMARY KEY (reponse_id, ref_id)
);

CREATE TABLE public.tag_vignette (
    tag_vignette_id SERIAL NOT NULL,
    vignette_id integer NOT NULL,
    tag_id integer NOT NULL,
    CONSTRAINT tag_vignette_pkey PRIMARY KEY (tag_vignette_id),
    CONSTRAINT tag_vignette_vignette_id_tag_id_key UNIQUE (vignette_id, tag_id)
);

CREATE TABLE public.tag_question (
    tag_question_id SERIAL NOT NULL,
    question_id integer NOT NULL,
    tag_id integer NOT NULL,
    CONSTRAINT tag_question_pkey PRIMARY KEY (tag_question_id),
    CONSTRAINT tag_question_question_id_tag_id_key UNIQUE (question_id, tag_id)
);

-- Clés étrangères (ajoutées après la création de toutes les tables)
ALTER TABLE public.questions ADD CONSTRAINT questions_vignette_id_fkey FOREIGN KEY (vignette_id) REFERENCES vignettes(vignette_id) ON DELETE SET NULL;
ALTER TABLE public.reponses ADD CONSTRAINT reponses_question_id_fkey FOREIGN KEY (question_id) REFERENCES questions(question_id) ON DELETE CASCADE;
ALTER TABLE public.reponse_reference ADD CONSTRAINT reponse_reference_reponse_id_fkey FOREIGN KEY (reponse_id) REFERENCES reponses(reponse_id) ON DELETE CASCADE;
ALTER TABLE public.reponse_reference ADD CONSTRAINT reponse_reference_ref_id_fkey FOREIGN KEY (ref_id) REFERENCES references_reco(ref_id) ON DELETE CASCADE;
ALTER TABLE public.tag_vignette ADD CONSTRAINT tag_vignette_tag_id_fkey FOREIGN KEY (tag_id) REFERENCES tag(tag_id) ON DELETE CASCADE;
ALTER TABLE public.tag_vignette ADD CONSTRAINT tag_vignette_vignette_id_fkey FOREIGN KEY (vignette_id) REFERENCES vignettes(vignette_id) ON DELETE CASCADE;
ALTER TABLE public.tag_question ADD CONSTRAINT tag_question_tag_id_fkey FOREIGN KEY (tag_id) REFERENCES tag(tag_id) ON DELETE CASCADE;
ALTER TABLE public.tag_question ADD CONSTRAINT tag_question_question_id_fkey FOREIGN KEY (question_id) REFERENCES questions(question_id) ON DELETE CASCADE;
