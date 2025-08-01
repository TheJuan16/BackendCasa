--
-- PostgreSQL database dump
--

-- Dumped from database version 17.5
-- Dumped by pg_dump version 17.5

-- Started on 2025-08-01 15:07:01

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 238 (class 1259 OID 29595)
-- Name: administrador; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.administrador (
    id bigint NOT NULL,
    apellido_paterno character varying(255) NOT NULL,
    apellido_materno character varying(255) NOT NULL,
    nombre character varying(255) NOT NULL,
    telefono character varying(255) NOT NULL,
    correo character varying(255) NOT NULL,
    cargo character varying(255) NOT NULL,
    usuario_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.administrador OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 29594)
-- Name: administrador_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.administrador_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.administrador_id_seq OWNER TO postgres;

--
-- TOC entry 5086 (class 0 OID 0)
-- Dependencies: 237
-- Name: administrador_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.administrador_id_seq OWNED BY public.administrador.id;


--
-- TOC entry 234 (class 1259 OID 29551)
-- Name: alumno; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.alumno (
    id bigint NOT NULL,
    apellido_paterno character varying(255) NOT NULL,
    apellido_materno character varying(255) NOT NULL,
    nombres character varying(255) NOT NULL,
    fecha_nacimiento date NOT NULL,
    edad integer NOT NULL,
    sexo character varying(255) NOT NULL,
    numero_telefono character varying(255) NOT NULL,
    numero_casa character varying(255),
    taller_cultural character varying(255),
    usuario_id bigint NOT NULL,
    tutor_id bigint,
    academico_id bigint,
    taller_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.alumno OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 29542)
-- Name: alumno_academico; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.alumno_academico (
    id bigint NOT NULL,
    estudio_alumno character varying(255) NOT NULL,
    grado_estudio character varying(255) NOT NULL,
    institucion_educativa character varying(255) NOT NULL,
    escuela_nueva character varying(255),
    estado character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.alumno_academico OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 29541)
-- Name: alumno_academico_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.alumno_academico_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.alumno_academico_id_seq OWNER TO postgres;

--
-- TOC entry 5087 (class 0 OID 0)
-- Dependencies: 231
-- Name: alumno_academico_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.alumno_academico_id_seq OWNED BY public.alumno_academico.id;


--
-- TOC entry 236 (class 1259 OID 29580)
-- Name: alumno_dato_medico; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.alumno_dato_medico (
    id bigint NOT NULL,
    alergia character varying(255) NOT NULL,
    alergia_descripcion character varying(255),
    tipo_sangre character varying(255) NOT NULL,
    tratamiento_medico boolean DEFAULT false NOT NULL,
    tratamiento_descripcion character varying(255),
    enfermedad_cronica character varying(255),
    enfermedad_descripcion character varying(255),
    tutor_emergencia character varying(255) NOT NULL,
    telefono_emergencia character varying(255) NOT NULL,
    alumno_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.alumno_dato_medico OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 29579)
-- Name: alumno_dato_medico_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.alumno_dato_medico_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.alumno_dato_medico_id_seq OWNER TO postgres;

--
-- TOC entry 5088 (class 0 OID 0)
-- Dependencies: 235
-- Name: alumno_dato_medico_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.alumno_dato_medico_id_seq OWNED BY public.alumno_dato_medico.id;


--
-- TOC entry 233 (class 1259 OID 29550)
-- Name: alumno_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.alumno_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.alumno_id_seq OWNER TO postgres;

--
-- TOC entry 5089 (class 0 OID 0)
-- Dependencies: 233
-- Name: alumno_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.alumno_id_seq OWNED BY public.alumno.id;


--
-- TOC entry 246 (class 1259 OID 29669)
-- Name: cache; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache OWNER TO postgres;

--
-- TOC entry 247 (class 1259 OID 29676)
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache_locks OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 29501)
-- Name: edificios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.edificios (
    id bigint NOT NULL,
    nombre_edificio character varying(255) NOT NULL,
    direccion character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.edificios OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 29500)
-- Name: edificios_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.edificios_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.edificios_id_seq OWNER TO postgres;

--
-- TOC entry 5090 (class 0 OID 0)
-- Dependencies: 225
-- Name: edificios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.edificios_id_seq OWNED BY public.edificios.id;


--
-- TOC entry 242 (class 1259 OID 29620)
-- Name: inscripcion_reinscripcion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inscripcion_reinscripcion (
    id bigint NOT NULL,
    tipo_pago character varying(255) NOT NULL,
    periodo character varying(255) NOT NULL,
    fecha_inscripcion date NOT NULL,
    estado character varying(255) NOT NULL,
    alumno_id bigint NOT NULL,
    taller_id bigint NOT NULL,
    pago_id bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.inscripcion_reinscripcion OWNER TO postgres;

--
-- TOC entry 241 (class 1259 OID 29619)
-- Name: inscripcion_reinscripcion_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.inscripcion_reinscripcion_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.inscripcion_reinscripcion_id_seq OWNER TO postgres;

--
-- TOC entry 5091 (class 0 OID 0)
-- Dependencies: 241
-- Name: inscripcion_reinscripcion_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.inscripcion_reinscripcion_id_seq OWNED BY public.inscripcion_reinscripcion.id;


--
-- TOC entry 224 (class 1259 OID 29487)
-- Name: maestros; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.maestros (
    id bigint NOT NULL,
    nombre character varying(255) NOT NULL,
    apellido_paterno character varying(255) NOT NULL,
    apellido_materno character varying(255) NOT NULL,
    telefono character varying(255) NOT NULL,
    correo character varying(255) NOT NULL,
    especialidad character varying(255) NOT NULL,
    usuario_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.maestros OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 29486)
-- Name: maestros_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.maestros_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.maestros_id_seq OWNER TO postgres;

--
-- TOC entry 5092 (class 0 OID 0)
-- Dependencies: 223
-- Name: maestros_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.maestros_id_seq OWNED BY public.maestros.id;


--
-- TOC entry 244 (class 1259 OID 29644)
-- Name: mensualidad; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mensualidad (
    id bigint NOT NULL,
    mes character varying(255) NOT NULL,
    alumno_id bigint NOT NULL,
    pago_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.mensualidad OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 29643)
-- Name: mensualidad_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.mensualidad_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.mensualidad_id_seq OWNER TO postgres;

--
-- TOC entry 5093 (class 0 OID 0)
-- Dependencies: 243
-- Name: mensualidad_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.mensualidad_id_seq OWNED BY public.mensualidad.id;


--
-- TOC entry 218 (class 1259 OID 29455)
-- Name: migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


ALTER TABLE public.migrations OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 29454)
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.migrations_id_seq OWNER TO postgres;

--
-- TOC entry 5094 (class 0 OID 0)
-- Dependencies: 217
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- TOC entry 240 (class 1259 OID 29609)
-- Name: pagos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pagos (
    id bigint NOT NULL,
    monto numeric(8,2) NOT NULL,
    folio character varying(255) NOT NULL,
    fecha_emision date NOT NULL,
    fecha_vencimiento date NOT NULL,
    estado character varying(255) NOT NULL,
    tipo_pago character varying(255) NOT NULL,
    pdf_ruta character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.pagos OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 29608)
-- Name: pagos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pagos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pagos_id_seq OWNER TO postgres;

--
-- TOC entry 5095 (class 0 OID 0)
-- Dependencies: 239
-- Name: pagos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pagos_id_seq OWNED BY public.pagos.id;


--
-- TOC entry 249 (class 1259 OID 29685)
-- Name: personal_access_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.personal_access_tokens (
    id bigint NOT NULL,
    tokenable_type character varying(255) NOT NULL,
    tokenable_id bigint NOT NULL,
    name text NOT NULL,
    token character varying(64) NOT NULL,
    abilities text,
    last_used_at timestamp(0) without time zone,
    expires_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.personal_access_tokens OWNER TO postgres;

--
-- TOC entry 248 (class 1259 OID 29684)
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.personal_access_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.personal_access_tokens_id_seq OWNER TO postgres;

--
-- TOC entry 5096 (class 0 OID 0)
-- Dependencies: 248
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.personal_access_tokens_id_seq OWNED BY public.personal_access_tokens.id;


--
-- TOC entry 228 (class 1259 OID 29510)
-- Name: salones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.salones (
    id bigint NOT NULL,
    nombre_salon character varying(255) NOT NULL,
    edificio_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.salones OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 29509)
-- Name: salones_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.salones_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.salones_id_seq OWNER TO postgres;

--
-- TOC entry 5097 (class 0 OID 0)
-- Dependencies: 227
-- Name: salones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.salones_id_seq OWNED BY public.salones.id;


--
-- TOC entry 245 (class 1259 OID 29660)
-- Name: sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity integer NOT NULL
);


ALTER TABLE public.sessions OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 29522)
-- Name: talleres; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.talleres (
    id bigint NOT NULL,
    nombre_taller character varying(255) NOT NULL,
    cupo_maximo integer NOT NULL,
    cupo_apartado integer DEFAULT 0,
    fecha_inicio date NOT NULL,
    fecha_final date NOT NULL,
    horario character varying(255) NOT NULL,
    edad_minima integer NOT NULL,
    edad_maxima integer,
    maestro_id bigint NOT NULL,
    salon_id bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.talleres OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 29521)
-- Name: talleres_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.talleres_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.talleres_id_seq OWNER TO postgres;

--
-- TOC entry 5098 (class 0 OID 0)
-- Dependencies: 229
-- Name: talleres_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.talleres_id_seq OWNED BY public.talleres.id;


--
-- TOC entry 222 (class 1259 OID 29473)
-- Name: tutor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tutor (
    id bigint NOT NULL,
    apellido_paterno character varying(255) NOT NULL,
    apellido_materno character varying(255) NOT NULL,
    nombres character varying(255) NOT NULL,
    numero_telefonico character varying(255) NOT NULL,
    correo character varying(255),
    domicilio character varying(255) NOT NULL,
    usuario_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.tutor OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 29472)
-- Name: tutor_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tutor_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tutor_id_seq OWNER TO postgres;

--
-- TOC entry 5099 (class 0 OID 0)
-- Dependencies: 221
-- Name: tutor_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tutor_id_seq OWNED BY public.tutor.id;


--
-- TOC entry 220 (class 1259 OID 29462)
-- Name: usuario; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuario (
    id bigint NOT NULL,
    curp character varying(18) NOT NULL,
    contrasena character varying(255) NOT NULL,
    role character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.usuario OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 29461)
-- Name: usuario_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuario_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuario_id_seq OWNER TO postgres;

--
-- TOC entry 5100 (class 0 OID 0)
-- Dependencies: 219
-- Name: usuario_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuario_id_seq OWNED BY public.usuario.id;


--
-- TOC entry 4836 (class 2604 OID 29598)
-- Name: administrador id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.administrador ALTER COLUMN id SET DEFAULT nextval('public.administrador_id_seq'::regclass);


--
-- TOC entry 4833 (class 2604 OID 29554)
-- Name: alumno id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno ALTER COLUMN id SET DEFAULT nextval('public.alumno_id_seq'::regclass);


--
-- TOC entry 4832 (class 2604 OID 29545)
-- Name: alumno_academico id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno_academico ALTER COLUMN id SET DEFAULT nextval('public.alumno_academico_id_seq'::regclass);


--
-- TOC entry 4834 (class 2604 OID 29583)
-- Name: alumno_dato_medico id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno_dato_medico ALTER COLUMN id SET DEFAULT nextval('public.alumno_dato_medico_id_seq'::regclass);


--
-- TOC entry 4828 (class 2604 OID 29504)
-- Name: edificios id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.edificios ALTER COLUMN id SET DEFAULT nextval('public.edificios_id_seq'::regclass);


--
-- TOC entry 4838 (class 2604 OID 29623)
-- Name: inscripcion_reinscripcion id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripcion_reinscripcion ALTER COLUMN id SET DEFAULT nextval('public.inscripcion_reinscripcion_id_seq'::regclass);


--
-- TOC entry 4827 (class 2604 OID 29490)
-- Name: maestros id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maestros ALTER COLUMN id SET DEFAULT nextval('public.maestros_id_seq'::regclass);


--
-- TOC entry 4839 (class 2604 OID 29647)
-- Name: mensualidad id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mensualidad ALTER COLUMN id SET DEFAULT nextval('public.mensualidad_id_seq'::regclass);


--
-- TOC entry 4824 (class 2604 OID 29458)
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- TOC entry 4837 (class 2604 OID 29612)
-- Name: pagos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagos ALTER COLUMN id SET DEFAULT nextval('public.pagos_id_seq'::regclass);


--
-- TOC entry 4840 (class 2604 OID 29688)
-- Name: personal_access_tokens id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN id SET DEFAULT nextval('public.personal_access_tokens_id_seq'::regclass);


--
-- TOC entry 4829 (class 2604 OID 29513)
-- Name: salones id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.salones ALTER COLUMN id SET DEFAULT nextval('public.salones_id_seq'::regclass);


--
-- TOC entry 4830 (class 2604 OID 29525)
-- Name: talleres id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.talleres ALTER COLUMN id SET DEFAULT nextval('public.talleres_id_seq'::regclass);


--
-- TOC entry 4826 (class 2604 OID 29476)
-- Name: tutor id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tutor ALTER COLUMN id SET DEFAULT nextval('public.tutor_id_seq'::regclass);


--
-- TOC entry 4825 (class 2604 OID 29465)
-- Name: usuario id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario ALTER COLUMN id SET DEFAULT nextval('public.usuario_id_seq'::regclass);


--
-- TOC entry 5069 (class 0 OID 29595)
-- Dependencies: 238
-- Data for Name: administrador; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.administrador (id, apellido_paterno, apellido_materno, nombre, telefono, correo, cargo, usuario_id, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5065 (class 0 OID 29551)
-- Dependencies: 234
-- Data for Name: alumno; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.alumno (id, apellido_paterno, apellido_materno, nombres, fecha_nacimiento, edad, sexo, numero_telefono, numero_casa, taller_cultural, usuario_id, tutor_id, academico_id, taller_id, created_at, updated_at) FROM stdin;
42	LKOJIUHGFDRFGTHYJU	JHGHJKJHGVHJK	KJHGHJKJHGHJ	2004-07-20	20	Femenino	1111111111	1111111111	\N	16	48	42	3	2025-08-01 00:32:38	2025-08-01 00:32:38
43	lkdrfgthyko	lkjihugyftthyjiko	poiuytrdftgyhuio	2025-07-31	20	Femenino	5555555555	2222222222	\N	16	49	43	4	2025-08-01 00:34:48	2025-08-01 00:34:48
47	jnhbgvfcdvgbhn	mkjnhbgvfgbhn	jnhbgvfgbhnj	2004-07-15	13	Masculino	1111111111	2222222222	\N	16	53	47	6	2025-08-01 01:13:15	2025-08-01 01:13:15
48	mkjiunhgytfrde	mkjnhbgvfcd	njhbgvfcd	2025-06-13	9	Femenino	6666666666	7777777777	\N	16	54	48	4	2025-08-01 01:15:27	2025-08-01 01:15:27
49	njhbgvfcdfvgbhnj	mkjnhbgvfcdx	mjnhbgvfcd	2017-06-07	4	Masculino	5555555555	6666666666	\N	16	55	49	3	2025-08-01 01:19:10	2025-08-01 01:19:10
50	njhbgvfdecfrgthyju	juhygtfr4deftgyhu	jhygtfrdfgtyhuji	2017-06-06	20	Femenino	5555555555	6666666666	\N	16	56	50	1	2025-08-01 01:23:40	2025-08-01 01:23:40
\.


--
-- TOC entry 5063 (class 0 OID 29542)
-- Dependencies: 232
-- Data for Name: alumno_academico; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.alumno_academico (id, estudio_alumno, grado_estudio, institucion_educativa, escuela_nueva, estado, created_at, updated_at) FROM stdin;
42	Si	LKJIHUGYFTDRGTYHUJI	Primaria Leonceo Gonzales	LKJIHUGYCFGHUJIKOJIH	Activo	2025-08-01 00:32:38	2025-08-01 00:32:38
43	Si	lkjihugyftdrfrgthyuko	Primaria Vicente Guerrero	mknjbhgfcvhjkljhg	Activo	2025-08-01 00:34:48	2025-08-01 00:34:48
47	Si	jnhbgvfcdvgbhnj	Primaria Vicente Guerrero	kmjnhbygtfrghyjumki	Activo	2025-08-01 01:13:15	2025-08-01 01:13:15
48	Si	mjnbhgvfdfghjj	Primaria Leonceo Gonzales	nhbgtvfrdvgbhnjmhbgvfcd	Activo	2025-08-01 01:15:27	2025-08-01 01:15:27
49	Si	hnbgvfcdfvgbhnbgvf	Primaria Leonceo Gonzales	nhbgvfdefrgthyygt	Activo	2025-08-01 01:19:10	2025-08-01 01:19:10
50	Si	njhgfdfghjhgfd	Primaria Sor Juana	jhngfdfghjgfdgh	Activo	2025-08-01 01:23:40	2025-08-01 01:23:40
\.


--
-- TOC entry 5067 (class 0 OID 29580)
-- Dependencies: 236
-- Data for Name: alumno_dato_medico; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.alumno_dato_medico (id, alergia, alergia_descripcion, tipo_sangre, tratamiento_medico, tratamiento_descripcion, enfermedad_cronica, enfermedad_descripcion, tutor_emergencia, telefono_emergencia, alumno_id, created_at, updated_at) FROM stdin;
12	Si	LKJHGFCHJUKILPÑ	A+	t	JNHBGVFGNHJKJHGFGH	Si	MKJHUGYFTDRFGTHYJUIK	LMKJHGFCXDCFGJIK	2222222222	42	2025-08-01 00:32:38	2025-08-01 00:32:38
13	Si	khjgfdfcgthyjukiolpjhg	A+	t	khjgyftdrsfrgthyujiko	Si	mkjhugyftdrgthyjuiko	kjhugyftdghyjukiljhgfh	7777777777	43	2025-08-01 00:34:48	2025-08-01 00:34:48
17	Si	mjnhbgvfcdefrvgbhnj	A+	t	njvfrcdefrgtyhu	Si	mjnhbgfrdcefrgtyh	mkjnhbgtfrdgthyuj	6666666666	47	2025-08-01 01:13:15	2025-08-01 01:13:15
18	Si	nhbgvfdegt	A+	t	nhbgvfcdfvgbh	No	nhbgvfcdfvgbh	gfdfghjhgfd	8888888888	48	2025-08-01 01:15:27	2025-08-01 01:15:27
19	Si	nhbgvfcdxszcdfvg	A+	t	nhbgvfcdexcfvgb	Si	nhbgvfcdfvgbh	bhgvfcdvgbhgvf	7777777777	49	2025-08-01 01:19:10	2025-08-01 01:19:10
20	No	dfghnjhgfghbnjkmjhgf	A-	t	hjgfrdefghjgf	Si	bgvfcdxscfvgbhn	nhbgvfcdxcfvgbhyjuyg	8888888888	50	2025-08-01 01:23:40	2025-08-01 01:23:40
\.


--
-- TOC entry 5077 (class 0 OID 29669)
-- Dependencies: 246
-- Data for Name: cache; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cache (key, value, expiration) FROM stdin;
\.


--
-- TOC entry 5078 (class 0 OID 29676)
-- Dependencies: 247
-- Data for Name: cache_locks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cache_locks (key, owner, expiration) FROM stdin;
\.


--
-- TOC entry 5057 (class 0 OID 29501)
-- Dependencies: 226
-- Data for Name: edificios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.edificios (id, nombre_edificio, direccion, created_at, updated_at) FROM stdin;
4	Edificio A	Guerrero 8, Barrio de San Pablo, 71270 San Pablo Huixtepec, Oax.	\N	\N
5	Edificio B	Guerrero 8, Barrio de San Pablo, 71270 San Pablo Huixtepec, Oax.	\N	\N
\.


--
-- TOC entry 5073 (class 0 OID 29620)
-- Dependencies: 242
-- Data for Name: inscripcion_reinscripcion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inscripcion_reinscripcion (id, tipo_pago, periodo, fecha_inscripcion, estado, alumno_id, taller_id, pago_id, created_at, updated_at) FROM stdin;
9	inscripción	Agosto-Diciembre	2025-08-01	pendiente	42	3	\N	2025-08-01 00:32:38	2025-08-01 00:32:38
10	inscripción	Agosto-Diciembre	2025-08-01	pendiente	43	4	\N	2025-08-01 00:34:48	2025-08-01 00:34:48
11	inscripción	Agosto-Diciembre	2025-08-01	pendiente	47	6	\N	2025-08-01 01:13:15	2025-08-01 01:13:15
12	inscripción	Agosto-Diciembre	2025-08-01	pendiente	48	4	\N	2025-08-01 01:15:27	2025-08-01 01:15:27
13	inscripción	Agosto-Diciembre	2025-08-01	pendiente	49	3	\N	2025-08-01 01:19:10	2025-08-01 01:19:10
14	inscripción	Agosto-Diciembre	2025-08-01	pendiente	50	1	\N	2025-08-01 01:23:40	2025-08-01 01:23:40
\.


--
-- TOC entry 5055 (class 0 OID 29487)
-- Dependencies: 224
-- Data for Name: maestros; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.maestros (id, nombre, apellido_paterno, apellido_materno, telefono, correo, especialidad, usuario_id, created_at, updated_at) FROM stdin;
11	Belén Estefanía	Corres	Hernández	9511234567	belen.corres@example.com	Taller de guitarra	7	2025-07-31 17:59:49	2025-07-31 17:59:49
12	Abdel Ulises	Pérez	García	9512345678	abdel.perez@example.com	Taller música y solfeo	8	2025-07-31 17:59:49	2025-07-31 17:59:49
13	Heriberto Alberto	Robles	Santiago	9513456789	heriberto.robles@example.com	Taller de dibujo infantil	9	2025-07-31 17:59:49	2025-07-31 17:59:49
14	José Manuel	Bautista	Sumano	9514567890	jose.bautista@example.com	Taller de fotografía	10	2025-07-31 17:59:49	2025-07-31 17:59:49
15	Cesar Isidro	Ortiz		9515678901	cesar.ortiz@example.com	Danza folclórica	11	2025-07-31 17:59:49	2025-07-31 17:59:49
16	Carlos Manuel	Ortiz	Martínez	9516789012	carlos.ortiz@example.com	Decoración en cerámica	12	2025-07-31 17:59:49	2025-07-31 17:59:49
17	Javier	Contreras	Ogarrio	9517890123	javier.contreras@example.com	Marimba	13	2025-07-31 17:59:49	2025-07-31 17:59:49
18	Francisco	Merlín	Soto	9518901234	francisco.merlin@example.com	Dibujo y pintura	14	2025-07-31 17:59:49	2025-07-31 17:59:49
19	Filiberto Victor	Cruz	Hernández	9519012345	filiberto.cruz@example.com	Dibujo y pintura	15	2025-07-31 17:59:49	2025-07-31 17:59:49
\.


--
-- TOC entry 5075 (class 0 OID 29644)
-- Dependencies: 244
-- Data for Name: mensualidad; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mensualidad (id, mes, alumno_id, pago_id, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5049 (class 0 OID 29455)
-- Dependencies: 218
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.migrations (id, migration, batch) FROM stdin;
1	2025_07_18_021009_create_usuario_table	1
2	2025_07_18_021138_create_tutor_table	1
3	2025_07_18_021448_create_maestros_table	1
4	2025_07_18_021629_create_edificio_table	1
5	2025_07_18_140914_create_salones_table	1
6	2025_07_18_141042_create_talleres_table	1
7	2025_07_18_144401_create_alumno_academico_table.	1
8	2025_07_18_144535_create_alumno_table	1
9	2025_07_18_144717_create_alumno_dato_medico_table	1
10	2025_07_18_144946_create_administrador_table	1
11	2025_07_18_145000_create_pagos_table	1
12	2025_07_18_145118_create_inscripcion_reinscripcion_table	1
13	2025_07_18_145357_create_mensualidad_table	1
14	2025_07_21_184654_create_sessions_table	1
15	2025_07_23_235739_create_cache_table	1
16	2025_07_29_171444_create_personal_access_tokens_table	2
\.


--
-- TOC entry 5071 (class 0 OID 29609)
-- Dependencies: 240
-- Data for Name: pagos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pagos (id, monto, folio, fecha_emision, fecha_vencimiento, estado, tipo_pago, pdf_ruta, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5080 (class 0 OID 29685)
-- Dependencies: 249
-- Data for Name: personal_access_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.personal_access_tokens (id, tokenable_type, tokenable_id, name, token, abilities, last_used_at, expires_at, created_at, updated_at) FROM stdin;
1	App\\Models\\Usuario	2	API Token	8462a5837c1787a50b1b204b09cd7717349a058f7e725447015de112ed13ede2	["*"]	\N	\N	2025-07-29 17:56:01	2025-07-29 17:56:01
2	App\\Models\\Usuario	3	API Token	36ac68f42ccff5b06229f8ef081e13608c7312c71510cdce9e2bf342cea8845f	["*"]	\N	\N	2025-07-29 18:06:18	2025-07-29 18:06:18
3	App\\Models\\Usuario	3	API Token	e7c4944ed0c6e79fe67895e272a51c82888d7fcf3ba2bb7bafbc54ed51bb3ac7	["*"]	\N	\N	2025-07-29 18:07:33	2025-07-29 18:07:33
16	App\\Models\\Usuario	3	API Token	2605bc8c8053f4e82ed0419c9c5d8a0350e0b31acb024507da7135c89f3ce88d	["*"]	2025-07-31 01:55:13	\N	2025-07-31 01:17:18	2025-07-31 01:55:13
5	App\\Models\\Usuario	4	API Token	f825ed7a4d1d29bc89c722f80a18da9c60e7ee60c3eaceeaf6b79d07dc46f1d0	["*"]	\N	\N	2025-07-29 23:47:26	2025-07-29 23:47:26
6	App\\Models\\Usuario	4	API Token	c2dc1564b67dbf13879e125c3d553675e9c4a489c2ef0bc222cc410e44b73703	["*"]	\N	\N	2025-07-29 23:47:33	2025-07-29 23:47:33
7	App\\Models\\Usuario	5	API Token	6b9a30cf98ff0edf43fade3a4a81e6d9082d35181a533ec720ec49a64290992b	["*"]	\N	\N	2025-07-29 23:49:10	2025-07-29 23:49:10
8	App\\Models\\Usuario	6	API Token	4ec1be9f2061cfbb2bf8d451988981e0b4200b94154b4543ede061ca820201d6	["*"]	\N	\N	2025-07-29 23:50:38	2025-07-29 23:50:38
9	App\\Models\\Usuario	1	API Token	9ae2419efe75ee970b1758ac837436205e86023d4c90c65eb9c630ae67f4a1a8	["*"]	\N	\N	2025-07-30 01:29:19	2025-07-30 01:29:19
10	App\\Models\\Usuario	1	API Token	b57c80420210f14b6b1e50d38d73328dd59e8cf02eca8f94b8122488ecbbd591	["*"]	\N	\N	2025-07-30 15:02:18	2025-07-30 15:02:18
4	App\\Models\\Usuario	3	API Token	3b15e2910d6f5bc6b041465383b38136cdb276d1ab8a7b9f6509469aed4d5b21	["*"]	2025-07-30 21:43:41	\N	2025-07-29 19:44:20	2025-07-30 21:43:41
17	App\\Models\\Usuario	16	API Token	51ac7cc3d4f78ba7359ea397c3960ffacdedc12f17f9bfa96544340ae3b50f9c	["*"]	2025-08-01 01:23:40	\N	2025-08-01 00:30:40	2025-08-01 01:23:40
11	App\\Models\\Usuario	1	API Token	42c81b415de9095b3484f3e890211ff3cf1eb8fe064bcadca9475dab77368156	["*"]	2025-07-31 00:38:22	\N	2025-07-30 21:35:10	2025-07-31 00:38:22
13	App\\Models\\Usuario	1	API Token	99d7734d8957e9e874e7196637be3e77bac1c7e4f5500fef444b1eb4add9efc5	["*"]	\N	\N	2025-07-31 00:39:10	2025-07-31 00:39:10
12	App\\Models\\Usuario	1	API Token	4cedbf2d073507d668bf1ee6cad3d9f192c20a92fa8c632573fc86cadc076627	["*"]	2025-07-31 00:45:50	\N	2025-07-30 21:53:01	2025-07-31 00:45:50
14	App\\Models\\Usuario	3	API Token	ddcba363550aab5534923aaf9e254088fc3d19d36a543855885d458c3057f99e	["*"]	\N	\N	2025-07-31 01:00:33	2025-07-31 01:00:33
15	App\\Models\\Usuario	3	API Token	03207744f0f7531d587b170b96cbf7128e695bae4ca3e78750af119db36765b4	["*"]	2025-07-31 01:11:42	\N	2025-07-31 01:08:03	2025-07-31 01:11:42
\.


--
-- TOC entry 5059 (class 0 OID 29510)
-- Dependencies: 228
-- Data for Name: salones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.salones (id, nombre_salon, edificio_id, created_at, updated_at) FROM stdin;
2	Salón 1	4	\N	\N
3	Salón 2	4	\N	\N
4	Salón 3	4	\N	\N
5	Salón 1	5	\N	\N
6	Salón 2	5	\N	\N
7	Salón 3	5	\N	\N
8	Salón 4	5	\N	\N
9	Salón 5	5	\N	\N
\.


--
-- TOC entry 5076 (class 0 OID 29660)
-- Dependencies: 245
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sessions (id, user_id, ip_address, user_agent, payload, last_activity) FROM stdin;
w9IW04oD2D4NLamhXRxaLdpLoEItdvCh9XcEc27P	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0	YTozOntzOjY6Il90b2tlbiI7czo0MDoieU0xQjVpY000ZEZaR0Y2amQyTnZYTFVoSlVHaHB2M0hwWWpldG5YbCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=	1753742475
pzpqPWlGS0kVXLtvyITtwMQMsvoIqDrG5ERSx5bn	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0	YTozOntzOjY6Il90b2tlbiI7czo0MDoiTElEZDNwZVdINGhsSHRzYXk4dnRRN3BZeDJKMjNZN3Z0OG5QRlFHaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=	1753754322
FFUx3DUsbS1q5RkmDR8U5fKxXvWL0m0nK3cvCK6l	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0	YTozOntzOjY6Il90b2tlbiI7czo0MDoiUjFYUU5Fc3ZubVljS2RtTHVYaHhhQXVDN1hhM2VYZHFuVUtPOU9tZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=	1753808645
v5eI3Jl5ArDUae7zgI2zJdAblvFdUdGaSap7m59z	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0	YTozOntzOjY6Il90b2tlbiI7czo0MDoiT2ZIb1l0N0ZvYWJOdkRIVlR3Yk9DMlpCcnhZMmszQ0ljbGdWWG5JMiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=	1753831155
y54KJwVF6OEGUFjpPAlFJw1ehHtlJcKHo3RT21Xx	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36	YTozOntzOjY6Il90b2tlbiI7czo0MDoiQVh3VnZpTE8xYWh2azZvR0ZUWEFFWEtrYk5OOGl1N0tYNW1yYmR6NCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=	1753831168
aGmJQpj2NLWMlmBT6MERF8AXOaR9cn8PxbRpcTON	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0	YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGhwemxVamZyRU1TY0xnb0l5cnJIOVJjSHl2U1g4SUFud0JHSHBvQSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=	1753887686
MNfK5GYDJqnXs0j1EteUjGat8UEWU5LKYLA20uNE	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0	YTozOntzOjY6Il90b2tlbiI7czo0MDoieE5MVkFJaUFIa2VJWEdOWmRGckZWUDBmUVlJUUw1bHl4QlhxMEpUViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=	1753911212
ApIyshXR6XwYKRbYVpydGMasaOZsXkVYCckmdmR0	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36	YTozOntzOjY6Il90b2tlbiI7czo0MDoiTU1XTzZRYXphaTM0UFpsUVlocDZKZjhlVzV0dWdiQW1QNEwySXhMYyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=	1753911224
\.


--
-- TOC entry 5061 (class 0 OID 29522)
-- Dependencies: 230
-- Data for Name: talleres; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.talleres (id, nombre_taller, cupo_maximo, cupo_apartado, fecha_inicio, fecha_final, horario, edad_minima, edad_maxima, maestro_id, salon_id, created_at, updated_at) FROM stdin;
1	Taller de Guitarra	25	\N	2025-08-05	2025-12-05	Lunes a viernes 5:00pm–6:00pm / Lunes-Miércoles-Viernes 6:00pm–7:30pm	9	\N	11	2	2025-07-31 18:26:48	2025-07-31 18:26:48
2	Taller de dibujo infantil	20	\N	2025-08-05	2025-12-05	Grupo 1: 5:00pm–6:00pm / Grupo 2: 6:00pm–7:00pm	5	7	12	3	2025-07-31 18:26:48	2025-07-31 18:26:48
3	Taller de musica y solfeo	20	\N	2025-08-05	2025-12-05	Lunes a viernes 5:00pm–8:00pm	7	\N	13	4	2025-07-31 18:26:48	2025-07-31 18:26:48
4	Taller de fotografia	20	\N	2025-08-05	2025-12-05	Martes y jueves 6:00pm–8:00pm	10	\N	14	5	2025-07-31 18:26:48	2025-07-31 18:26:48
5	Taller de danza folclorica	50	\N	2025-08-05	2025-12-05	5:00–6:00pm (5 a 11 años) / 6:00–7:30pm (12+ años)	5	\N	15	6	2025-07-31 18:26:48	2025-07-31 18:26:48
6	Taller de ballet clasico	16	\N	2025-08-05	2025-12-05	Grupo 1: 5:00–6:00 / Grupo 2: 6:00–7:00 / Grupo 3: 7:00–8:00	5	18	16	7	2025-07-31 18:26:48	2025-07-31 18:26:48
7	Taller de decoracion en ceramica	25	\N	2025-08-05	2025-12-05	Lunes a viernes 5:00pm–8:00pm	7	\N	17	8	2025-07-31 18:26:48	2025-07-31 18:26:48
8	Taller de marimba	12	\N	2025-08-05	2025-12-05	Martes y jueves 4:00pm–6:00pm	10	\N	18	9	2025-07-31 18:26:48	2025-07-31 18:26:48
9	Taller de dibujo y pintura	60	\N	2025-08-05	2025-12-05	4:00–5:00pm (8 a 10 años) / 5:00–6:00pm (11+ años)	8	\N	19	9	2025-07-31 18:26:48	2025-07-31 18:26:48
\.


--
-- TOC entry 5053 (class 0 OID 29473)
-- Dependencies: 222
-- Data for Name: tutor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tutor (id, apellido_paterno, apellido_materno, nombres, numero_telefonico, correo, domicilio, usuario_id, created_at, updated_at) FROM stdin;
48	ÑKLJIHUGYVFHYUJIO	LNJBHVGCFDFVGBHJKL	LKJHVGCFGVHJK	3333333333	KJFGCDGTHYUJIKO@gmail.com	bhgvfcdswajhugyftrd	16	2025-08-01 00:32:38	2025-08-01 00:32:38
49	kjihugyftgthyjukilpkjihgvfcvhjk	iudsdfrgthyjukiihugyftdr	jhugyftcdrcgthyjukihgf	8888888888	jihugyftdrftgyhui@gmail.com	lkjihuyftrdftgyhlp	16	2025-08-01 00:34:48	2025-08-01 00:34:48
53	mkjnhbgvfgbhnjmk	kmjnhbgvfgbhnjmk	lkijuhygtfyhjuik	222222222	njhuygtfrderfgt@gmail.com	jnhbgvfrcdrghnjh	16	2025-08-01 01:13:15	2025-08-01 01:13:15
54	njbhvgcfghjhg	hbgvfdefrvgthyygtfr	hgfrdefrgtyhujygtf	nhygtfrdeftgyhu	kjhgfdghjhg@gmail.com	nhbgtfvrderftghygtfr	16	2025-08-01 01:15:27	2025-08-01 01:15:27
55	nhbgvfcdfvgbhnbgvf	nhbgvfcvgbhnjbgvf	nhbgvfcdvgbhnjbgvf	1111111111	hgbvfdfghn@gmail.com	nhbgvfcdefvgbhgvfc	16	2025-08-01 01:19:10	2025-08-01 01:19:10
56	jnhgfdfgh	njhbgvfcdxszxdcfvgbh	mjkhygtfrdesdrftgyh	7777777777	njhbgvfcdxsdcf@gmail.com	asdcfgthyjuhygtfdsfrgthy	16	2025-08-01 01:23:40	2025-08-01 01:23:40
\.


--
-- TOC entry 5051 (class 0 OID 29462)
-- Dependencies: 220
-- Data for Name: usuario; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuario (id, curp, contrasena, role, created_at, updated_at) FROM stdin;
7	COHB950103MOCRRL05	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa1aUwvY3E4aG/2e2kFx0df5LF6	maestro	2025-07-31 17:40:00	2025-07-31 17:40:00
8	PEGA870724HOCRRB04	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa1aUwvY3E4aG/2e2kFx0df5LF6	maestro	2025-07-31 17:40:00	2025-07-31 17:40:00
9	ROSH881020HOCBNR00	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa1aUwvY3E4aG/2e2kFx0df5LF6	maestro	2025-07-31 17:40:00	2025-07-31 17:40:00
10	BASM890817HOCTMN08	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa1aUwvY3E4aG/2e2kFx0df5LF6	maestro	2025-07-31 17:40:00	2025-07-31 17:40:00
11	IICC970520HOCSRS09	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa1aUwvY3E4aG/2e2kFx0df5LF6	maestro	2025-07-31 17:40:00	2025-07-31 17:40:00
12	OIMC870326HOCRRR03	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa1aUwvY3E4aG/2e2kFx0df5LF6	maestro	2025-07-31 17:40:00	2025-07-31 17:40:00
13	COOJ620130HOCNGV06	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa1aUwvY3E4aG/2e2kFx0df5LF6	maestro	2025-07-31 17:40:00	2025-07-31 17:40:00
14	MESF910921HOCRTR03	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa1aUwvY3E4aG/2e2kFx0df5LF6	maestro	2025-07-31 17:40:00	2025-07-31 17:40:00
15	CUHF620514HOCRRL01	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa1aUwvY3E4aG/2e2kFx0df5LF6	maestro	2025-07-31 17:40:00	2025-07-31 17:40:00
16	CURP12345678909876	$2y$12$e9sxQMPneFKfwmCwVlEtY.1Fmkm6SPO6rd.khW1J9/YOVA6JY99uq	Usuario	2025-08-01 00:30:30	2025-08-01 00:30:30
\.


--
-- TOC entry 5101 (class 0 OID 0)
-- Dependencies: 237
-- Name: administrador_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.administrador_id_seq', 1, false);


--
-- TOC entry 5102 (class 0 OID 0)
-- Dependencies: 231
-- Name: alumno_academico_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.alumno_academico_id_seq', 50, true);


--
-- TOC entry 5103 (class 0 OID 0)
-- Dependencies: 235
-- Name: alumno_dato_medico_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.alumno_dato_medico_id_seq', 20, true);


--
-- TOC entry 5104 (class 0 OID 0)
-- Dependencies: 233
-- Name: alumno_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.alumno_id_seq', 50, true);


--
-- TOC entry 5105 (class 0 OID 0)
-- Dependencies: 225
-- Name: edificios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.edificios_id_seq', 5, true);


--
-- TOC entry 5106 (class 0 OID 0)
-- Dependencies: 241
-- Name: inscripcion_reinscripcion_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.inscripcion_reinscripcion_id_seq', 14, true);


--
-- TOC entry 5107 (class 0 OID 0)
-- Dependencies: 223
-- Name: maestros_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.maestros_id_seq', 19, true);


--
-- TOC entry 5108 (class 0 OID 0)
-- Dependencies: 243
-- Name: mensualidad_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.mensualidad_id_seq', 1, false);


--
-- TOC entry 5109 (class 0 OID 0)
-- Dependencies: 217
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.migrations_id_seq', 16, true);


--
-- TOC entry 5110 (class 0 OID 0)
-- Dependencies: 239
-- Name: pagos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pagos_id_seq', 1, false);


--
-- TOC entry 5111 (class 0 OID 0)
-- Dependencies: 248
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.personal_access_tokens_id_seq', 17, true);


--
-- TOC entry 5112 (class 0 OID 0)
-- Dependencies: 227
-- Name: salones_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.salones_id_seq', 9, true);


--
-- TOC entry 5113 (class 0 OID 0)
-- Dependencies: 229
-- Name: talleres_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.talleres_id_seq', 3, true);


--
-- TOC entry 5114 (class 0 OID 0)
-- Dependencies: 221
-- Name: tutor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tutor_id_seq', 56, true);


--
-- TOC entry 5115 (class 0 OID 0)
-- Dependencies: 219
-- Name: usuario_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuario_id_seq', 16, true);


--
-- TOC entry 4864 (class 2606 OID 29602)
-- Name: administrador administrador_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.administrador
    ADD CONSTRAINT administrador_pkey PRIMARY KEY (id);


--
-- TOC entry 4858 (class 2606 OID 29549)
-- Name: alumno_academico alumno_academico_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno_academico
    ADD CONSTRAINT alumno_academico_pkey PRIMARY KEY (id);


--
-- TOC entry 4862 (class 2606 OID 29588)
-- Name: alumno_dato_medico alumno_dato_medico_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno_dato_medico
    ADD CONSTRAINT alumno_dato_medico_pkey PRIMARY KEY (id);


--
-- TOC entry 4860 (class 2606 OID 29558)
-- Name: alumno alumno_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno
    ADD CONSTRAINT alumno_pkey PRIMARY KEY (id);


--
-- TOC entry 4880 (class 2606 OID 29682)
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- TOC entry 4878 (class 2606 OID 29675)
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- TOC entry 4852 (class 2606 OID 29508)
-- Name: edificios edificios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.edificios
    ADD CONSTRAINT edificios_pkey PRIMARY KEY (id);


--
-- TOC entry 4870 (class 2606 OID 29627)
-- Name: inscripcion_reinscripcion inscripcion_reinscripcion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripcion_reinscripcion
    ADD CONSTRAINT inscripcion_reinscripcion_pkey PRIMARY KEY (id);


--
-- TOC entry 4850 (class 2606 OID 29494)
-- Name: maestros maestros_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maestros
    ADD CONSTRAINT maestros_pkey PRIMARY KEY (id);


--
-- TOC entry 4872 (class 2606 OID 29649)
-- Name: mensualidad mensualidad_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mensualidad
    ADD CONSTRAINT mensualidad_pkey PRIMARY KEY (id);


--
-- TOC entry 4842 (class 2606 OID 29460)
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- TOC entry 4866 (class 2606 OID 29618)
-- Name: pagos pagos_folio_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagos
    ADD CONSTRAINT pagos_folio_unique UNIQUE (folio);


--
-- TOC entry 4868 (class 2606 OID 29616)
-- Name: pagos pagos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagos
    ADD CONSTRAINT pagos_pkey PRIMARY KEY (id);


--
-- TOC entry 4883 (class 2606 OID 29692)
-- Name: personal_access_tokens personal_access_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_pkey PRIMARY KEY (id);


--
-- TOC entry 4885 (class 2606 OID 29695)
-- Name: personal_access_tokens personal_access_tokens_token_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_token_unique UNIQUE (token);


--
-- TOC entry 4854 (class 2606 OID 29515)
-- Name: salones salones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.salones
    ADD CONSTRAINT salones_pkey PRIMARY KEY (id);


--
-- TOC entry 4875 (class 2606 OID 29666)
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- TOC entry 4856 (class 2606 OID 29530)
-- Name: talleres talleres_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.talleres
    ADD CONSTRAINT talleres_pkey PRIMARY KEY (id);


--
-- TOC entry 4848 (class 2606 OID 29480)
-- Name: tutor tutor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tutor
    ADD CONSTRAINT tutor_pkey PRIMARY KEY (id);


--
-- TOC entry 4844 (class 2606 OID 29471)
-- Name: usuario usuario_curp_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_curp_unique UNIQUE (curp);


--
-- TOC entry 4846 (class 2606 OID 29469)
-- Name: usuario usuario_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_pkey PRIMARY KEY (id);


--
-- TOC entry 4881 (class 1259 OID 29696)
-- Name: personal_access_tokens_expires_at_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX personal_access_tokens_expires_at_index ON public.personal_access_tokens USING btree (expires_at);


--
-- TOC entry 4886 (class 1259 OID 29693)
-- Name: personal_access_tokens_tokenable_type_tokenable_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX personal_access_tokens_tokenable_type_tokenable_id_index ON public.personal_access_tokens USING btree (tokenable_type, tokenable_id);


--
-- TOC entry 4873 (class 1259 OID 29668)
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- TOC entry 4876 (class 1259 OID 29667)
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- TOC entry 4897 (class 2606 OID 29603)
-- Name: administrador administrador_usuario_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.administrador
    ADD CONSTRAINT administrador_usuario_id_foreign FOREIGN KEY (usuario_id) REFERENCES public.usuario(id) ON DELETE CASCADE;


--
-- TOC entry 4892 (class 2606 OID 29569)
-- Name: alumno alumno_academico_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno
    ADD CONSTRAINT alumno_academico_id_foreign FOREIGN KEY (academico_id) REFERENCES public.alumno_academico(id) ON DELETE SET NULL;


--
-- TOC entry 4896 (class 2606 OID 29589)
-- Name: alumno_dato_medico alumno_dato_medico_alumno_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno_dato_medico
    ADD CONSTRAINT alumno_dato_medico_alumno_id_foreign FOREIGN KEY (alumno_id) REFERENCES public.alumno(id) ON DELETE CASCADE;


--
-- TOC entry 4893 (class 2606 OID 29574)
-- Name: alumno alumno_taller_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno
    ADD CONSTRAINT alumno_taller_id_foreign FOREIGN KEY (taller_id) REFERENCES public.talleres(id) ON DELETE SET NULL;


--
-- TOC entry 4894 (class 2606 OID 29564)
-- Name: alumno alumno_tutor_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno
    ADD CONSTRAINT alumno_tutor_id_foreign FOREIGN KEY (tutor_id) REFERENCES public.tutor(id) ON DELETE CASCADE;


--
-- TOC entry 4895 (class 2606 OID 29559)
-- Name: alumno alumno_usuario_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno
    ADD CONSTRAINT alumno_usuario_id_foreign FOREIGN KEY (usuario_id) REFERENCES public.usuario(id) ON DELETE CASCADE;


--
-- TOC entry 4898 (class 2606 OID 29628)
-- Name: inscripcion_reinscripcion inscripcion_reinscripcion_alumno_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripcion_reinscripcion
    ADD CONSTRAINT inscripcion_reinscripcion_alumno_id_foreign FOREIGN KEY (alumno_id) REFERENCES public.alumno(id) ON DELETE CASCADE;


--
-- TOC entry 4899 (class 2606 OID 29638)
-- Name: inscripcion_reinscripcion inscripcion_reinscripcion_pago_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripcion_reinscripcion
    ADD CONSTRAINT inscripcion_reinscripcion_pago_id_foreign FOREIGN KEY (pago_id) REFERENCES public.pagos(id) ON DELETE CASCADE;


--
-- TOC entry 4900 (class 2606 OID 29633)
-- Name: inscripcion_reinscripcion inscripcion_reinscripcion_taller_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripcion_reinscripcion
    ADD CONSTRAINT inscripcion_reinscripcion_taller_id_foreign FOREIGN KEY (taller_id) REFERENCES public.talleres(id) ON DELETE CASCADE;


--
-- TOC entry 4888 (class 2606 OID 29495)
-- Name: maestros maestros_usuario_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maestros
    ADD CONSTRAINT maestros_usuario_id_foreign FOREIGN KEY (usuario_id) REFERENCES public.usuario(id) ON DELETE CASCADE;


--
-- TOC entry 4901 (class 2606 OID 29650)
-- Name: mensualidad mensualidad_alumno_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mensualidad
    ADD CONSTRAINT mensualidad_alumno_id_foreign FOREIGN KEY (alumno_id) REFERENCES public.alumno(id) ON DELETE CASCADE;


--
-- TOC entry 4902 (class 2606 OID 29655)
-- Name: mensualidad mensualidad_pago_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mensualidad
    ADD CONSTRAINT mensualidad_pago_id_foreign FOREIGN KEY (pago_id) REFERENCES public.pagos(id) ON DELETE CASCADE;


--
-- TOC entry 4889 (class 2606 OID 29516)
-- Name: salones salones_edificio_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.salones
    ADD CONSTRAINT salones_edificio_id_foreign FOREIGN KEY (edificio_id) REFERENCES public.edificios(id) ON DELETE CASCADE;


--
-- TOC entry 4890 (class 2606 OID 29531)
-- Name: talleres talleres_maestro_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.talleres
    ADD CONSTRAINT talleres_maestro_id_foreign FOREIGN KEY (maestro_id) REFERENCES public.maestros(id) ON DELETE CASCADE;


--
-- TOC entry 4891 (class 2606 OID 29536)
-- Name: talleres talleres_salon_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.talleres
    ADD CONSTRAINT talleres_salon_id_foreign FOREIGN KEY (salon_id) REFERENCES public.salones(id) ON DELETE SET NULL;


--
-- TOC entry 4887 (class 2606 OID 29481)
-- Name: tutor tutor_usuario_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tutor
    ADD CONSTRAINT tutor_usuario_id_foreign FOREIGN KEY (usuario_id) REFERENCES public.usuario(id) ON DELETE CASCADE;


-- Completed on 2025-08-01 15:07:01

--
-- PostgreSQL database dump complete
--

