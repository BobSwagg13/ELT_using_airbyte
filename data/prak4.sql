--
-- PostgreSQL database dump
--

\restrict xWLEUIdZmiL1M2SIbxbrTZHb3BX8kc6sjibAAtftceSLLld7rwCfa8mEapVM2Q4

-- Dumped from database version 14.19 (Homebrew)
-- Dumped by pg_dump version 18.0

-- Started on 2025-12-12 07:19:03 WIB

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

--
-- TOC entry 3922 (class 1262 OID 16769)
-- Name: elt_destination; Type: DATABASE; Schema: -; Owner: bobkunanda
--

CREATE DATABASE elt_destination WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.UTF-8';


ALTER DATABASE elt_destination OWNER TO bobkunanda;

\unrestrict xWLEUIdZmiL1M2SIbxbrTZHb3BX8kc6sjibAAtftceSLLld7rwCfa8mEapVM2Q4
\connect elt_destination
\restrict xWLEUIdZmiL1M2SIbxbrTZHb3BX8kc6sjibAAtftceSLLld7rwCfa8mEapVM2Q4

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

--
-- TOC entry 4 (class 2615 OID 2200)
-- Name: public; Type: SCHEMA; Schema: -; Owner: bobkunanda
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO bobkunanda;

--
-- TOC entry 6 (class 2615 OID 17007)
-- Name: warehouse; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA warehouse;


ALTER SCHEMA warehouse OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 223 (class 1259 OID 16872)
-- Name: actor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.actor (
    _airbyte_raw_id character varying NOT NULL,
    _airbyte_extracted_at timestamp with time zone NOT NULL,
    _airbyte_meta jsonb NOT NULL,
    _airbyte_generation_id bigint NOT NULL,
    actor_id bigint,
    last_name character varying,
    birth_year bigint,
    first_name character varying,
    gender_full character varying,
    last_update timestamp without time zone,
    nationality character varying
);


ALTER TABLE public.actor OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16829)
-- Name: address; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.address (
    _airbyte_raw_id character varying NOT NULL,
    _airbyte_extracted_at timestamp with time zone NOT NULL,
    _airbyte_meta jsonb NOT NULL,
    _airbyte_generation_id bigint NOT NULL,
    phone character varying,
    address character varying,
    city_id bigint,
    address2 character varying,
    district character varying,
    address_id bigint,
    last_update timestamp without time zone,
    postal_code character varying
);


ALTER TABLE public.address OWNER TO postgres;

--
-- TOC entry 211 (class 1259 OID 16787)
-- Name: category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.category (
    _airbyte_raw_id character varying NOT NULL,
    _airbyte_extracted_at timestamp with time zone NOT NULL,
    _airbyte_meta jsonb NOT NULL,
    _airbyte_generation_id bigint NOT NULL,
    name character varying,
    category_id bigint,
    last_update timestamp without time zone
);


ALTER TABLE public.category OWNER TO postgres;

--
-- TOC entry 216 (class 1259 OID 16824)
-- Name: city; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.city (
    _airbyte_raw_id character varying NOT NULL,
    _airbyte_extracted_at timestamp with time zone NOT NULL,
    _airbyte_meta jsonb NOT NULL,
    _airbyte_generation_id bigint NOT NULL,
    city character varying,
    city_id bigint,
    country_id bigint,
    last_update timestamp without time zone
);


ALTER TABLE public.city OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 16836)
-- Name: country; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.country (
    _airbyte_raw_id character varying NOT NULL,
    _airbyte_extracted_at timestamp with time zone NOT NULL,
    _airbyte_meta jsonb NOT NULL,
    _airbyte_generation_id bigint NOT NULL,
    country_id bigint,
    last_update timestamp without time zone,
    country_code character varying,
    country_name character varying
);


ALTER TABLE public.country OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16837)
-- Name: customer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer (
    _airbyte_raw_id character varying NOT NULL,
    _airbyte_extracted_at timestamp with time zone NOT NULL,
    _airbyte_meta jsonb NOT NULL,
    _airbyte_generation_id bigint NOT NULL,
    email character varying,
    store_id bigint,
    last_name character varying,
    activebool character varying,
    address_id bigint,
    first_name character varying,
    create_date character varying,
    customer_id bigint,
    last_update timestamp without time zone
);


ALTER TABLE public.customer OWNER TO postgres;

--
-- TOC entry 210 (class 1259 OID 16782)
-- Name: film; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.film (
    _airbyte_raw_id character varying NOT NULL,
    _airbyte_extracted_at timestamp with time zone NOT NULL,
    _airbyte_meta jsonb NOT NULL,
    _airbyte_generation_id bigint NOT NULL,
    title character varying,
    length bigint,
    rating character varying,
    film_id bigint,
    description character varying,
    language_id bigint,
    last_update timestamp without time zone,
    rental_rate numeric,
    release_year character varying,
    rental_duration bigint,
    replacement_cost numeric,
    special_features character varying
);


ALTER TABLE public.film OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16867)
-- Name: film_actor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.film_actor (
    _airbyte_raw_id character varying NOT NULL,
    _airbyte_extracted_at timestamp with time zone NOT NULL,
    _airbyte_meta jsonb NOT NULL,
    _airbyte_generation_id bigint NOT NULL,
    film_id bigint,
    actor_id bigint,
    last_update timestamp without time zone
);


ALTER TABLE public.film_actor OWNER TO postgres;

--
-- TOC entry 212 (class 1259 OID 16794)
-- Name: film_category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.film_category (
    _airbyte_raw_id character varying NOT NULL,
    _airbyte_extracted_at timestamp with time zone NOT NULL,
    _airbyte_meta jsonb NOT NULL,
    _airbyte_generation_id bigint NOT NULL,
    film_id bigint,
    category_id bigint,
    last_update timestamp without time zone
);


ALTER TABLE public.film_category OWNER TO postgres;

--
-- TOC entry 213 (class 1259 OID 16795)
-- Name: inventory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inventory (
    _airbyte_raw_id character varying NOT NULL,
    _airbyte_extracted_at timestamp with time zone NOT NULL,
    _airbyte_meta jsonb NOT NULL,
    _airbyte_generation_id bigint NOT NULL,
    film_id bigint,
    store_id bigint,
    last_update timestamp without time zone,
    inventory_id bigint
);


ALTER TABLE public.inventory OWNER TO postgres;

--
-- TOC entry 214 (class 1259 OID 16806)
-- Name: language; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.language (
    _airbyte_raw_id character varying NOT NULL,
    _airbyte_extracted_at timestamp with time zone NOT NULL,
    _airbyte_meta jsonb NOT NULL,
    _airbyte_generation_id bigint NOT NULL,
    name character varying,
    language_id bigint,
    last_update timestamp without time zone
);


ALTER TABLE public.language OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16848)
-- Name: payment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment (
    _airbyte_raw_id character varying NOT NULL,
    _airbyte_extracted_at timestamp with time zone NOT NULL,
    _airbyte_meta jsonb NOT NULL,
    _airbyte_generation_id bigint NOT NULL,
    amount character varying,
    staff_id bigint,
    rental_id bigint,
    payment_id bigint,
    customer_id bigint,
    payment_date character varying
);


ALTER TABLE public.payment OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16849)
-- Name: rental; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rental (
    _airbyte_raw_id character varying NOT NULL,
    _airbyte_extracted_at timestamp with time zone NOT NULL,
    _airbyte_meta jsonb NOT NULL,
    _airbyte_generation_id bigint NOT NULL,
    staff_id bigint,
    rental_id bigint,
    customer_id bigint,
    last_update timestamp without time zone,
    rental_date character varying,
    return_date character varying,
    inventory_id bigint
);


ALTER TABLE public.rental OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 16879)
-- Name: staff; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.staff (
    _airbyte_raw_id character varying NOT NULL,
    _airbyte_extracted_at timestamp with time zone NOT NULL,
    _airbyte_meta jsonb NOT NULL,
    _airbyte_generation_id bigint NOT NULL,
    email character varying,
    active bigint,
    password character varying,
    staff_id bigint,
    store_id bigint,
    username character varying,
    last_name character varying,
    address_id bigint,
    first_name character varying,
    last_update timestamp without time zone
);


ALTER TABLE public.staff OWNER TO postgres;

--
-- TOC entry 215 (class 1259 OID 16809)
-- Name: store; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.store (
    _airbyte_raw_id character varying NOT NULL,
    _airbyte_extracted_at timestamp with time zone NOT NULL,
    _airbyte_meta jsonb NOT NULL,
    _airbyte_generation_id bigint NOT NULL,
    store_id bigint,
    address_id bigint,
    store_name character varying,
    last_update timestamp without time zone,
    manager_staff_id bigint
);


ALTER TABLE public.store OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 17052)
-- Name: bridge_rental_actor; Type: TABLE; Schema: warehouse; Owner: postgres
--

CREATE TABLE warehouse.bridge_rental_actor (
    rental_key integer NOT NULL,
    actor_key integer NOT NULL
);


ALTER TABLE warehouse.bridge_rental_actor OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 17018)
-- Name: dim_actor; Type: TABLE; Schema: warehouse; Owner: postgres
--

CREATE TABLE warehouse.dim_actor (
    actor_key integer NOT NULL,
    actor_id integer NOT NULL,
    first_name character varying(45) NOT NULL,
    last_name character varying(45) NOT NULL,
    full_name character varying(91),
    birth_year integer,
    age integer,
    gender_code character(1)
);


ALTER TABLE warehouse.dim_actor OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 17017)
-- Name: dim_actor_actor_key_seq; Type: SEQUENCE; Schema: warehouse; Owner: postgres
--

CREATE SEQUENCE warehouse.dim_actor_actor_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE warehouse.dim_actor_actor_key_seq OWNER TO postgres;

--
-- TOC entry 3924 (class 0 OID 0)
-- Dependencies: 227
-- Name: dim_actor_actor_key_seq; Type: SEQUENCE OWNED BY; Schema: warehouse; Owner: postgres
--

ALTER SEQUENCE warehouse.dim_actor_actor_key_seq OWNED BY warehouse.dim_actor.actor_key;


--
-- TOC entry 226 (class 1259 OID 17009)
-- Name: dim_film; Type: TABLE; Schema: warehouse; Owner: postgres
--

CREATE TABLE warehouse.dim_film (
    film_key integer NOT NULL,
    film_id integer NOT NULL,
    title character varying(255) NOT NULL,
    release_year integer,
    language_name character varying(20),
    category_name character varying(25),
    rating character varying(10),
    rating_code integer,
    length_category character varying(20)
);


ALTER TABLE warehouse.dim_film OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 17008)
-- Name: dim_film_film_key_seq; Type: SEQUENCE; Schema: warehouse; Owner: postgres
--

CREATE SEQUENCE warehouse.dim_film_film_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE warehouse.dim_film_film_key_seq OWNER TO postgres;

--
-- TOC entry 3925 (class 0 OID 0)
-- Dependencies: 225
-- Name: dim_film_film_key_seq; Type: SEQUENCE OWNED BY; Schema: warehouse; Owner: postgres
--

ALTER SEQUENCE warehouse.dim_film_film_key_seq OWNED BY warehouse.dim_film.film_key;


--
-- TOC entry 230 (class 1259 OID 17027)
-- Name: dim_store; Type: TABLE; Schema: warehouse; Owner: postgres
--

CREATE TABLE warehouse.dim_store (
    store_key integer NOT NULL,
    store_id integer NOT NULL,
    store_name character varying(50),
    city character varying(50),
    country_name character varying(50),
    country_region character varying(20)
);


ALTER TABLE warehouse.dim_store OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 17026)
-- Name: dim_store_store_key_seq; Type: SEQUENCE; Schema: warehouse; Owner: postgres
--

CREATE SEQUENCE warehouse.dim_store_store_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE warehouse.dim_store_store_key_seq OWNER TO postgres;

--
-- TOC entry 3926 (class 0 OID 0)
-- Dependencies: 229
-- Name: dim_store_store_key_seq; Type: SEQUENCE OWNED BY; Schema: warehouse; Owner: postgres
--

ALTER SEQUENCE warehouse.dim_store_store_key_seq OWNED BY warehouse.dim_store.store_key;


--
-- TOC entry 232 (class 1259 OID 17036)
-- Name: fact_rental; Type: TABLE; Schema: warehouse; Owner: postgres
--

CREATE TABLE warehouse.fact_rental (
    rental_key integer NOT NULL,
    rental_id integer NOT NULL,
    film_key integer NOT NULL,
    store_key integer NOT NULL,
    customer_id integer NOT NULL,
    staff_id integer NOT NULL,
    inventory_id integer NOT NULL,
    rental_date character varying(19) NOT NULL,
    return_date character varying(19),
    amount numeric(5,2),
    payment_date character varying(19),
    rental_duration_days integer,
    amount_category character varying(10)
);


ALTER TABLE warehouse.fact_rental OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 17035)
-- Name: fact_rental_rental_key_seq; Type: SEQUENCE; Schema: warehouse; Owner: postgres
--

CREATE SEQUENCE warehouse.fact_rental_rental_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE warehouse.fact_rental_rental_key_seq OWNER TO postgres;

--
-- TOC entry 3927 (class 0 OID 0)
-- Dependencies: 231
-- Name: fact_rental_rental_key_seq; Type: SEQUENCE OWNED BY; Schema: warehouse; Owner: postgres
--

ALTER SEQUENCE warehouse.fact_rental_rental_key_seq OWNED BY warehouse.fact_rental.rental_key;


--
-- TOC entry 3716 (class 2604 OID 17021)
-- Name: dim_actor actor_key; Type: DEFAULT; Schema: warehouse; Owner: postgres
--

ALTER TABLE ONLY warehouse.dim_actor ALTER COLUMN actor_key SET DEFAULT nextval('warehouse.dim_actor_actor_key_seq'::regclass);


--
-- TOC entry 3715 (class 2604 OID 17012)
-- Name: dim_film film_key; Type: DEFAULT; Schema: warehouse; Owner: postgres
--

ALTER TABLE ONLY warehouse.dim_film ALTER COLUMN film_key SET DEFAULT nextval('warehouse.dim_film_film_key_seq'::regclass);


--
-- TOC entry 3717 (class 2604 OID 17030)
-- Name: dim_store store_key; Type: DEFAULT; Schema: warehouse; Owner: postgres
--

ALTER TABLE ONLY warehouse.dim_store ALTER COLUMN store_key SET DEFAULT nextval('warehouse.dim_store_store_key_seq'::regclass);


--
-- TOC entry 3718 (class 2604 OID 17039)
-- Name: fact_rental rental_key; Type: DEFAULT; Schema: warehouse; Owner: postgres
--

ALTER TABLE ONLY warehouse.fact_rental ALTER COLUMN rental_key SET DEFAULT nextval('warehouse.fact_rental_rental_key_seq'::regclass);


--
-- TOC entry 3906 (class 0 OID 16872)
-- Dependencies: 223
-- Data for Name: actor; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.actor VALUES ('019b0e3b-295a-7bd5-a289-21ad6e842b19', '2025-12-11 23:25:16.023+07', '{"changes": [], "sync_id": 3}', 1, 1, 'GUINESS', 1970, 'PENELOPE', 'Female', '2025-12-10 18:02:19.908148', 'American');
INSERT INTO public.actor VALUES ('019b0e3b-297b-7aad-97d8-f0be2c92a2c1', '2025-12-11 23:25:16.023+07', '{"changes": [], "sync_id": 3}', 1, 2, 'WAHLBERG', 1965, 'NICK', 'Male', '2025-12-10 18:02:19.908148', 'British');
INSERT INTO public.actor VALUES ('019b0e3b-297c-775e-ae9e-7a16157491ef', '2025-12-11 23:25:16.023+07', '{"changes": [], "sync_id": 3}', 1, 3, 'CHASE', 1972, 'ED', 'Male', '2025-12-10 18:02:19.908148', 'Canadian');
INSERT INTO public.actor VALUES ('019b0e3b-297c-7dd0-8c43-7a97c9f49d8a', '2025-12-11 23:25:16.023+07', '{"changes": [], "sync_id": 3}', 1, 4, 'DAVIS', 1968, 'JENNIFER', 'Female', '2025-12-10 18:02:19.908148', 'American');
INSERT INTO public.actor VALUES ('019b0e3b-297c-7e67-9d4a-788b727b8aad', '2025-12-11 23:25:16.023+07', '{"changes": [], "sync_id": 3}', 1, 5, 'LOLLOBRIGIDA', 1975, 'JOHNNY', 'Male', '2025-12-10 18:02:19.908148', 'Australian');
INSERT INTO public.actor VALUES ('019b0e3b-297d-72ab-92d5-272000bd93ab', '2025-12-11 23:25:16.023+07', '{"changes": [], "sync_id": 3}', 1, 6, 'NICHOLSON', 1963, 'BETTE', 'Female', '2025-12-10 18:02:19.908148', 'French');
INSERT INTO public.actor VALUES ('019b0e3b-297d-765a-ba52-f71e0fb71e80', '2025-12-11 23:25:16.023+07', '{"changes": [], "sync_id": 3}', 1, 7, 'MOSTEL', 1971, 'GRACE', 'Female', '2025-12-10 18:02:19.908148', 'German');
INSERT INTO public.actor VALUES ('019b0e3b-297d-79e2-b6aa-a2d5acf8adf1', '2025-12-11 23:25:16.023+07', '{"changes": [], "sync_id": 3}', 1, 8, 'JOHANSSON', 1969, 'MATTHEW', 'Male', '2025-12-10 18:02:19.908148', 'Italian');
INSERT INTO public.actor VALUES ('019b0e3b-297e-76ef-bb78-65c2ca60782c', '2025-12-11 23:25:16.023+07', '{"changes": [], "sync_id": 3}', 1, 9, 'SWANK', 1974, 'JOE', 'Male', '2025-12-10 18:02:19.908148', 'Spanish');
INSERT INTO public.actor VALUES ('019b0e3b-297e-7e9a-99f6-4a929092de00', '2025-12-11 23:25:16.023+07', '{"changes": [], "sync_id": 3}', 1, 10, 'GABLE', 1967, 'CHRISTIAN', 'Male', '2025-12-10 18:02:19.908148', 'American');


--
-- TOC entry 3900 (class 0 OID 16829)
-- Dependencies: 217
-- Data for Name: address; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.address VALUES ('019b0e37-bf56-7a1e-bf08-0713467b367c', '2025-12-11 23:21:32.196+07', '{"changes": [], "sync_id": 2}', 1, '403-555-0100', '47 MySakila Drive', 1, NULL, 'Alberta', 1, '2025-12-10 18:02:05.19398', 'T1H 1Y8');
INSERT INTO public.address VALUES ('019b0e37-bf72-73c6-9677-4d782b7c786e', '2025-12-11 23:21:32.196+07', '{"changes": [], "sync_id": 2}', 1, '07-5555-0200', '28 MySQL Boulevard', 2, NULL, 'QLD', 2, '2025-12-10 18:02:05.19398', '4101');
INSERT INTO public.address VALUES ('019b0e37-bf73-7fc7-97bf-7e18ace7e718', '2025-12-11 23:21:32.196+07', '{"changes": [], "sync_id": 2}', 1, '022-555-0300', '23 Workhaven Lane', 3, NULL, 'Jawa Barat', 3, '2025-12-10 18:02:05.19398', '40132');
INSERT INTO public.address VALUES ('019b0e37-bf73-7fb5-926d-d33bf76b6d63', '2025-12-11 23:21:32.196+07', '{"changes": [], "sync_id": 2}', 1, '020-5555-0400', '1411 Lillydale Drive', 4, NULL, 'Greater London', 4, '2025-12-10 18:02:05.19398', 'SW1A 1AA');
INSERT INTO public.address VALUES ('019b0e37-bf74-7fb6-90c6-275e5cfcfafe', '2025-12-11 23:21:32.196+07', '{"changes": [], "sync_id": 2}', 1, '02-5555-0500', '1913 Hanoi Way', 5, NULL, 'NSW', 5, '2025-12-10 18:02:05.19398', '2000');


--
-- TOC entry 3894 (class 0 OID 16787)
-- Dependencies: 211
-- Data for Name: category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.category VALUES ('019b0e32-a75d-768c-b6f2-2332329d5a17', '2025-12-11 23:15:58.095+07', '{"changes": [], "sync_id": 1}', 1, 'Action', 1, '2025-12-10 18:00:35.662883');
INSERT INTO public.category VALUES ('019b0e32-a77d-7023-98b4-801c53cee77d', '2025-12-11 23:15:58.095+07', '{"changes": [], "sync_id": 1}', 1, 'Animation', 2, '2025-12-10 18:00:35.662883');
INSERT INTO public.category VALUES ('019b0e32-a77e-7b80-ba74-0bf04803fff5', '2025-12-11 23:15:58.095+07', '{"changes": [], "sync_id": 1}', 1, 'Comedy', 3, '2025-12-10 18:00:35.662883');
INSERT INTO public.category VALUES ('019b0e32-a77e-71de-a8d6-524d2a030013', '2025-12-11 23:15:58.095+07', '{"changes": [], "sync_id": 1}', 1, 'Drama', 4, '2025-12-10 18:00:35.662883');
INSERT INTO public.category VALUES ('019b0e32-a77f-7c67-9a6d-fa1fbadaf308', '2025-12-11 23:15:58.095+07', '{"changes": [], "sync_id": 1}', 1, 'Horror', 5, '2025-12-10 18:00:35.662883');
INSERT INTO public.category VALUES ('019b0e32-a77f-79bb-a76f-ba8cffe48f6f', '2025-12-11 23:15:58.095+07', '{"changes": [], "sync_id": 1}', 1, 'Documentary', 6, '2025-12-10 18:00:35.662883');
INSERT INTO public.category VALUES ('019b0e32-a780-79d2-8716-eb388588287c', '2025-12-11 23:15:58.095+07', '{"changes": [], "sync_id": 1}', 1, 'Sci-Fi', 7, '2025-12-10 18:00:35.662883');
INSERT INTO public.category VALUES ('019b0e32-a780-7a7c-89f2-978813447e92', '2025-12-11 23:15:58.095+07', '{"changes": [], "sync_id": 1}', 1, 'Family', 8, '2025-12-10 18:00:35.662883');
INSERT INTO public.category VALUES ('019b0e32-a781-70c8-99f4-32a0a17ec08d', '2025-12-11 23:15:58.095+07', '{"changes": [], "sync_id": 1}', 1, 'Romance', 9, '2025-12-10 18:00:35.662883');
INSERT INTO public.category VALUES ('019b0e32-a781-74e3-9838-2f9db7c694a8', '2025-12-11 23:15:58.095+07', '{"changes": [], "sync_id": 1}', 1, 'Thriller', 10, '2025-12-10 18:00:35.662883');


--
-- TOC entry 3899 (class 0 OID 16824)
-- Dependencies: 216
-- Data for Name: city; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.city VALUES ('019b0e37-bf76-7117-a6dc-f5849de9b980', '2025-12-11 23:21:32.212+07', '{"changes": [], "sync_id": 2}', 1, 'Lethbridge', 1, 2, '2025-12-10 18:02:05.190001');
INSERT INTO public.city VALUES ('019b0e37-bf79-7ffd-81b1-fd4c1d9d8edb', '2025-12-11 23:21:32.212+07', '{"changes": [], "sync_id": 2}', 1, 'Woodridge', 2, 1, '2025-12-10 18:02:05.190001');
INSERT INTO public.city VALUES ('019b0e37-bf79-7691-8522-d6add3cf6264', '2025-12-11 23:21:32.212+07', '{"changes": [], "sync_id": 2}', 1, 'Bandung', 3, 3, '2025-12-10 18:02:05.190001');
INSERT INTO public.city VALUES ('019b0e37-bf7d-7144-a12d-081c74e70469', '2025-12-11 23:21:32.212+07', '{"changes": [], "sync_id": 2}', 1, 'London', 4, 4, '2025-12-10 18:02:05.190001');
INSERT INTO public.city VALUES ('019b0e37-bf7e-7883-a23e-9116921f29dc', '2025-12-11 23:21:32.212+07', '{"changes": [], "sync_id": 2}', 1, 'Sydney', 5, 5, '2025-12-10 18:02:05.190001');


--
-- TOC entry 3901 (class 0 OID 16836)
-- Dependencies: 218
-- Data for Name: country; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.country VALUES ('019b0e37-bf7e-7110-9c82-7a474b549831', '2025-12-11 23:21:32.217+07', '{"changes": [], "sync_id": 2}', 1, 1, '2025-12-10 18:02:05.184482', 'USA', 'United States');
INSERT INTO public.country VALUES ('019b0e37-bf81-7198-89f6-8b58a622ddfa', '2025-12-11 23:21:32.217+07', '{"changes": [], "sync_id": 2}', 1, 2, '2025-12-10 18:02:05.184482', 'CAN', 'Canada');
INSERT INTO public.country VALUES ('019b0e37-bf81-789f-93d2-f60c3fc55714', '2025-12-11 23:21:32.217+07', '{"changes": [], "sync_id": 2}', 1, 3, '2025-12-10 18:02:05.184482', 'IDN', 'Indonesia');
INSERT INTO public.country VALUES ('019b0e37-bf82-7adc-94b6-088b3ff1accd', '2025-12-11 23:21:32.217+07', '{"changes": [], "sync_id": 2}', 1, 4, '2025-12-10 18:02:05.184482', 'GBR', 'United Kingdom');
INSERT INTO public.country VALUES ('019b0e37-bf82-7a67-8ef8-54f3bfabd4ba', '2025-12-11 23:21:32.217+07', '{"changes": [], "sync_id": 2}', 1, 5, '2025-12-10 18:02:05.184482', 'AUS', 'Australia');


--
-- TOC entry 3902 (class 0 OID 16837)
-- Dependencies: 219
-- Data for Name: customer; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.customer VALUES ('019b0e37-bf82-74e8-98c1-70a16cbb9102', '2025-12-11 23:21:32.222+07', '{"changes": [], "sync_id": 2}', 1, 'MARY.SMITH@sakilacustomer.org', 1, 'SMITH', 'true', 3, 'MARY', '2006-02-14', 1, '2025-12-10 18:02:05.202665');
INSERT INTO public.customer VALUES ('019b0e37-bf85-7b81-80ae-1d81bd8c31b3', '2025-12-11 23:21:32.222+07', '{"changes": [], "sync_id": 2}', 1, 'PATRICIA.JOHNSON@sakilacustomer.org', 1, 'JOHNSON', 'true', 4, 'PATRICIA', '2006-02-14', 2, '2025-12-10 18:02:05.202665');
INSERT INTO public.customer VALUES ('019b0e37-bf85-71a4-8179-452350fc571f', '2025-12-11 23:21:32.222+07', '{"changes": [], "sync_id": 2}', 1, 'LINDA.WILLIAMS@sakilacustomer.org', 1, 'WILLIAMS', 'true', 5, 'LINDA', '2006-02-14', 3, '2025-12-10 18:02:05.202665');
INSERT INTO public.customer VALUES ('019b0e37-bf86-75ac-85c3-3efeb2ca2095', '2025-12-11 23:21:32.222+07', '{"changes": [], "sync_id": 2}', 1, 'BARBARA.JONES@sakilacustomer.org', 2, 'JONES', 'true', 3, 'BARBARA', '2006-02-14', 4, '2025-12-10 18:02:05.202665');
INSERT INTO public.customer VALUES ('019b0e37-bf86-72fa-a8d5-472811004091', '2025-12-11 23:21:32.222+07', '{"changes": [], "sync_id": 2}', 1, 'ELIZABETH.BROWN@sakilacustomer.org', 1, 'BROWN', 'false', 4, 'ELIZABETH', '2006-02-14', 5, '2025-12-10 18:02:05.202665');
INSERT INTO public.customer VALUES ('019b0e37-bf86-72f0-8234-6941c762cad2', '2025-12-11 23:21:32.222+07', '{"changes": [], "sync_id": 2}', 1, 'JENNIFER.DAVIS@sakilacustomer.org', 2, 'DAVIS', 'true', 5, 'JENNIFER', '2006-02-14', 6, '2025-12-10 18:02:05.202665');
INSERT INTO public.customer VALUES ('019b0e37-bf87-7eca-81ff-973fbeb4f68a', '2025-12-11 23:21:32.222+07', '{"changes": [], "sync_id": 2}', 1, 'MARIA.MILLER@sakilacustomer.org', 1, 'MILLER', 'true', 1, 'MARIA', '2006-02-14', 7, '2025-12-10 18:02:05.202665');
INSERT INTO public.customer VALUES ('019b0e37-bf87-7deb-b8ce-b55b8109225d', '2025-12-11 23:21:32.222+07', '{"changes": [], "sync_id": 2}', 1, 'SUSAN.WILSON@sakilacustomer.org', 2, 'WILSON', 'true', 2, 'SUSAN', '2006-02-14', 8, '2025-12-10 18:02:05.202665');
INSERT INTO public.customer VALUES ('019b0e37-bf87-7375-b36f-90d0ced62465', '2025-12-11 23:21:32.222+07', '{"changes": [], "sync_id": 2}', 1, 'MARGARET.MOORE@sakilacustomer.org', 1, 'MOORE', 'true', 3, 'MARGARET', '2006-02-14', 9, '2025-12-10 18:02:05.202665');
INSERT INTO public.customer VALUES ('019b0e37-bf87-70f0-ba23-3e8aa8e6534c', '2025-12-11 23:21:32.222+07', '{"changes": [], "sync_id": 2}', 1, 'DOROTHY.TAYLOR@sakilacustomer.org', 2, 'TAYLOR', 'true', 4, 'DOROTHY', '2006-02-14', 10, '2025-12-10 18:02:05.202665');


--
-- TOC entry 3893 (class 0 OID 16782)
-- Dependencies: 210
-- Data for Name: film; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.film VALUES ('019b0e32-a785-7a45-afe5-cdff8422a370', '2025-12-11 23:15:58.111+07', '{"changes": [], "sync_id": 1}', 1, 'ACADEMY DINOSAUR', 86, 'PG', 1, 'Epic Drama of a Feminist And a Mad Scientist', 1, '2025-12-10 18:00:35.667757', 0.99, '2006', 6, 20.99, 'Deleted Scenes,Behind the Scenes');
INSERT INTO public.film VALUES ('019b0e32-a789-746a-8aea-bab1ef29c073', '2025-12-11 23:15:58.111+07', '{"changes": [], "sync_id": 1}', 1, 'ACE GOLDFINGER', 48, 'G', 2, 'Astounding Epistle of a Database Administrator', 1, '2025-12-10 18:00:35.667757', 4.99, '2006', 3, 12.99, 'Trailers,Deleted Scenes');
INSERT INTO public.film VALUES ('019b0e32-a78a-7d4b-8199-0936efea1c83', '2025-12-11 23:15:58.111+07', '{"changes": [], "sync_id": 1}', 1, 'ADAPTATION HOLES', 50, 'NC17', 3, 'Astounding Reflection of a Lumberjack', 1, '2025-12-10 18:00:35.667757', 2.99, '2006', 7, 18.99, 'Trailers,Deleted Scenes');
INSERT INTO public.film VALUES ('019b0e32-a78b-770d-b352-a25ca44dba8c', '2025-12-11 23:15:58.111+07', '{"changes": [], "sync_id": 1}', 1, 'AFFAIR PREJUDICE', 117, 'G', 4, 'Fanciful Documentary of a Frisbee', 1, '2025-12-10 18:00:35.667757', 2.99, '2006', 5, 26.99, 'Commentaries,Behind the Scenes');
INSERT INTO public.film VALUES ('019b0e32-a78b-7483-a007-889f8423bb18', '2025-12-11 23:15:58.111+07', '{"changes": [], "sync_id": 1}', 1, 'AFRICAN EGG', 130, 'G', 5, 'Fast-Paced Documentary of a Pastry Chef', 1, '2025-12-10 18:00:35.667757', 2.99, '2006', 6, 22.99, 'Deleted Scenes');
INSERT INTO public.film VALUES ('019b0e32-a78b-7fc7-908d-0896416f9fd7', '2025-12-11 23:15:58.111+07', '{"changes": [], "sync_id": 1}', 1, 'AGENT TRUMAN', 169, 'PG', 6, 'Intrepid Panorama of a Robot And a Boy', 1, '2025-12-10 18:00:35.667757', 2.99, '2006', 3, 17.99, 'Deleted Scenes');
INSERT INTO public.film VALUES ('019b0e32-a78c-7a46-8432-be0913c73799', '2025-12-11 23:15:58.111+07', '{"changes": [], "sync_id": 1}', 1, 'AIRPLANE SIERRA', 62, 'PG13', 7, 'Touching Saga of a Hunter And a Butler', 1, '2025-12-10 18:00:35.667757', 4.99, '2006', 6, 28.99, 'Trailers,Deleted Scenes');
INSERT INTO public.film VALUES ('019b0e32-a78c-743c-b3b5-367cb86b52ff', '2025-12-11 23:15:58.111+07', '{"changes": [], "sync_id": 1}', 1, 'AIRPORT POLLOCK', 54, 'R', 8, 'Epic Tale of a Moose And a Girl', 1, '2025-12-10 18:00:35.667757', 4.99, '2006', 6, 15.99, 'Trailers');
INSERT INTO public.film VALUES ('019b0e32-a78d-7b69-b62e-ee60921f7011', '2025-12-11 23:15:58.111+07', '{"changes": [], "sync_id": 1}', 1, 'ALABAMA DEVIL', 114, 'PG13', 9, 'Thoughtful Panorama of a Database Administrator', 1, '2025-12-10 18:00:35.667757', 2.99, '2006', 3, 21.99, 'Trailers,Deleted Scenes');
INSERT INTO public.film VALUES ('019b0e32-a78d-78f0-851b-5bb3fc40cefa', '2025-12-11 23:15:58.111+07', '{"changes": [], "sync_id": 1}', 1, 'ALADDIN CALENDAR', 63, 'NC17', 10, 'Action-Packed Tale of a Man And a Lumberjack', 1, '2025-12-10 18:00:35.667757', 4.99, '2006', 6, 24.99, 'Trailers,Deleted Scenes');


--
-- TOC entry 3905 (class 0 OID 16867)
-- Dependencies: 222
-- Data for Name: film_actor; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.film_actor VALUES ('019b0e3b-2980-7e97-aa81-7f145e18af31', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 1, 1, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2983-712b-83be-48cb3a716d8c', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 1, 10, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2983-7de1-959c-9f09a816113f', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 2, 1, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2984-7dec-bbab-4465a0f7522f', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 2, 2, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2984-7a1d-9f4f-4c454fa706ce', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 2, 3, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2984-76e1-9311-705664524c8c', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 3, 1, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2984-719d-a328-67f01f26aeed', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 3, 2, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2985-77a6-9d39-88a5e92fd0c3', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 3, 3, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2985-71e1-8a56-e24a9c4e97ab', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 3, 4, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2985-73b6-b83c-148f773e8e38', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 4, 1, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2986-7dea-9357-60f4a78e3abd', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 4, 4, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2986-796b-8fa0-0dde383440ae', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 4, 5, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2986-7359-95e7-52088b066ec7', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 5, 1, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2986-75e5-ab46-12732f1b5e30', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 5, 4, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2987-7686-a2f6-22ac46cf19f4', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 5, 6, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2987-7553-8318-8d7c2223acb9', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 5, 7, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2987-7a10-a0e8-b6fb45d0ae4e', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 6, 1, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2987-7de2-a6c3-eff705d0dcbf', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 6, 2, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2987-72b8-9af9-5bd1750f4ecc', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 6, 5, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2988-7e3b-a5d2-a041be05ddc1', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 6, 7, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2988-7dca-a5b8-a01aa62a7268', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 7, 8, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2988-7cae-829d-4bbea67c42bc', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 7, 9, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2988-70c9-bfee-6949f3ea72a5', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 8, 8, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2989-7d9d-a976-9a5f59e353cd', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 8, 9, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2989-7b7c-8563-2decc2700986', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 8, 10, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2989-7b57-a581-993eaeddea8f', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 9, 6, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-2989-7e6d-93d6-68cd88ee0704', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 9, 7, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-298a-7359-8cc8-608c2c9670e8', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 10, 5, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-298a-775f-a8c4-d25e565ddbb2', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 10, 9, '2025-12-10 18:02:19.990485');
INSERT INTO public.film_actor VALUES ('019b0e3b-298a-7211-a683-c5d469bc7402', '2025-12-11 23:25:16.038+07', '{"changes": [], "sync_id": 3}', 1, 10, 10, '2025-12-10 18:02:19.990485');


--
-- TOC entry 3895 (class 0 OID 16794)
-- Dependencies: 212
-- Data for Name: film_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.film_category VALUES ('019b0e32-a78e-7648-a844-685deaabaf86', '2025-12-11 23:15:58.141+07', '{"changes": [], "sync_id": 1}', 1, 1, 6, '2025-12-10 18:00:35.671489');
INSERT INTO public.film_category VALUES ('019b0e32-a791-7e37-8a73-b5edb250e877', '2025-12-11 23:15:58.141+07', '{"changes": [], "sync_id": 1}', 1, 2, 5, '2025-12-10 18:00:35.671489');
INSERT INTO public.film_category VALUES ('019b0e32-a792-7a74-8332-b561914e83c7', '2025-12-11 23:15:58.141+07', '{"changes": [], "sync_id": 1}', 1, 3, 6, '2025-12-10 18:00:35.671489');
INSERT INTO public.film_category VALUES ('019b0e32-a792-75fd-a2cc-d2283e6e3bd8', '2025-12-11 23:15:58.141+07', '{"changes": [], "sync_id": 1}', 1, 4, 5, '2025-12-10 18:00:35.671489');
INSERT INTO public.film_category VALUES ('019b0e32-a792-7791-b4c8-b74f5925ffd2', '2025-12-11 23:15:58.141+07', '{"changes": [], "sync_id": 1}', 1, 5, 8, '2025-12-10 18:00:35.671489');
INSERT INTO public.film_category VALUES ('019b0e32-a793-7956-8b55-fcf25229bd8e', '2025-12-11 23:15:58.141+07', '{"changes": [], "sync_id": 1}', 1, 6, 1, '2025-12-10 18:00:35.671489');
INSERT INTO public.film_category VALUES ('019b0e32-a793-7805-a27e-421e7c927eeb', '2025-12-11 23:15:58.141+07', '{"changes": [], "sync_id": 1}', 1, 7, 3, '2025-12-10 18:00:35.671489');
INSERT INTO public.film_category VALUES ('019b0e32-a793-7ea1-8b2b-2b72ccbb5970', '2025-12-11 23:15:58.141+07', '{"changes": [], "sync_id": 1}', 1, 8, 5, '2025-12-10 18:00:35.671489');
INSERT INTO public.film_category VALUES ('019b0e32-a793-7b9d-9e9d-bc5dd41641c1', '2025-12-11 23:15:58.141+07', '{"changes": [], "sync_id": 1}', 1, 9, 5, '2025-12-10 18:00:35.671489');
INSERT INTO public.film_category VALUES ('019b0e32-a794-7d60-9576-e7a5dbbce364', '2025-12-11 23:15:58.141+07', '{"changes": [], "sync_id": 1}', 1, 10, 1, '2025-12-10 18:00:35.671489');


--
-- TOC entry 3896 (class 0 OID 16795)
-- Dependencies: 213
-- Data for Name: inventory; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.inventory VALUES ('019b0e32-a794-7bcd-8620-ef4f88f6590f', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 1, 1, '2025-12-10 18:00:37.230355', 1);
INSERT INTO public.inventory VALUES ('019b0e32-a797-7f73-9fb6-5a8636938609', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 1, 1, '2025-12-10 18:00:37.230355', 2);
INSERT INTO public.inventory VALUES ('019b0e32-a797-7c03-b833-5bd728f0d82d', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 1, 2, '2025-12-10 18:00:37.230355', 3);
INSERT INTO public.inventory VALUES ('019b0e32-a797-7ad8-9515-b011ce4a2908', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 1, 2, '2025-12-10 18:00:37.230355', 4);
INSERT INTO public.inventory VALUES ('019b0e32-a798-723b-aa72-5e28799d66aa', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 2, 1, '2025-12-10 18:00:37.230355', 5);
INSERT INTO public.inventory VALUES ('019b0e32-a798-7828-868b-fe7f8377b419', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 2, 1, '2025-12-10 18:00:37.230355', 6);
INSERT INTO public.inventory VALUES ('019b0e32-a798-7f5a-a1f5-631ea914d8fd', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 2, 2, '2025-12-10 18:00:37.230355', 7);
INSERT INTO public.inventory VALUES ('019b0e32-a799-7b8a-ac9c-732abb333dcf', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 3, 1, '2025-12-10 18:00:37.230355', 8);
INSERT INTO public.inventory VALUES ('019b0e32-a799-743e-b740-734e92d34126', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 3, 2, '2025-12-10 18:00:37.230355', 9);
INSERT INTO public.inventory VALUES ('019b0e32-a799-70c2-81dd-a3e5115e972f', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 4, 1, '2025-12-10 18:00:37.230355', 10);
INSERT INTO public.inventory VALUES ('019b0e32-a79a-790f-b40b-b558fce39a1a', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 4, 1, '2025-12-10 18:00:37.230355', 11);
INSERT INTO public.inventory VALUES ('019b0e32-a79a-750c-a16b-0eeaef36f1f1', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 4, 2, '2025-12-10 18:00:37.230355', 12);
INSERT INTO public.inventory VALUES ('019b0e32-a79b-762a-a3e6-19b301ff88fc', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 5, 1, '2025-12-10 18:00:37.230355', 13);
INSERT INTO public.inventory VALUES ('019b0e32-a79b-72d0-8f25-0e6207704359', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 5, 2, '2025-12-10 18:00:37.230355', 14);
INSERT INTO public.inventory VALUES ('019b0e32-a7a1-7958-91db-c75a30382101', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 6, 1, '2025-12-10 18:00:37.230355', 15);
INSERT INTO public.inventory VALUES ('019b0e32-a7a1-705b-9f28-f9dcaf57111d', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 6, 1, '2025-12-10 18:00:37.230355', 16);
INSERT INTO public.inventory VALUES ('019b0e32-a7a1-7dbc-919e-f8d167334e0b', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 6, 2, '2025-12-10 18:00:37.230355', 17);
INSERT INTO public.inventory VALUES ('019b0e32-a7a2-7880-9831-9d49aef7a753', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 7, 1, '2025-12-10 18:00:37.230355', 18);
INSERT INTO public.inventory VALUES ('019b0e32-a7a2-76ae-aadc-2e0ad5aae645', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 7, 2, '2025-12-10 18:00:37.230355', 19);
INSERT INTO public.inventory VALUES ('019b0e32-a7a2-7b32-a1ab-b5821616f1d5', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 8, 1, '2025-12-10 18:00:37.230355', 20);
INSERT INTO public.inventory VALUES ('019b0e32-a7a3-7b60-8433-994b68189a90', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 8, 1, '2025-12-10 18:00:37.230355', 21);
INSERT INTO public.inventory VALUES ('019b0e32-a7a3-7a02-9e93-1c8ca2e2d535', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 8, 2, '2025-12-10 18:00:37.230355', 22);
INSERT INTO public.inventory VALUES ('019b0e32-a7a4-773e-84e1-10064aa90966', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 9, 1, '2025-12-10 18:00:37.230355', 23);
INSERT INTO public.inventory VALUES ('019b0e32-a7a4-735a-8b56-fd2183e47b41', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 9, 2, '2025-12-10 18:00:37.230355', 24);
INSERT INTO public.inventory VALUES ('019b0e32-a7a4-7ec9-a8e8-b5b38725e1d7', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 10, 1, '2025-12-10 18:00:37.230355', 25);
INSERT INTO public.inventory VALUES ('019b0e32-a7a5-7881-af79-ec3e22228413', '2025-12-11 23:15:58.15+07', '{"changes": [], "sync_id": 1}', 1, 10, 2, '2025-12-10 18:00:37.230355', 26);


--
-- TOC entry 3897 (class 0 OID 16806)
-- Dependencies: 214
-- Data for Name: language; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.language VALUES ('019b0e32-a7a5-79ea-a469-222066e8e431', '2025-12-11 23:15:58.156+07', '{"changes": [], "sync_id": 1}', 1, 'English', 1, '2025-12-10 18:00:35.657552');
INSERT INTO public.language VALUES ('019b0e32-a7a9-7add-9ba5-9a8e655c17f4', '2025-12-11 23:15:58.156+07', '{"changes": [], "sync_id": 1}', 1, 'Italian', 2, '2025-12-10 18:00:35.657552');
INSERT INTO public.language VALUES ('019b0e32-a7aa-7cd8-86ea-f3e85daca04e', '2025-12-11 23:15:58.156+07', '{"changes": [], "sync_id": 1}', 1, 'Japanese', 3, '2025-12-10 18:00:35.657552');
INSERT INTO public.language VALUES ('019b0e32-a7aa-70fc-948d-09228b68bb0d', '2025-12-11 23:15:58.156+07', '{"changes": [], "sync_id": 1}', 1, 'Mandarin', 4, '2025-12-10 18:00:35.657552');
INSERT INTO public.language VALUES ('019b0e32-a7ab-7dad-b63a-100b2ede738e', '2025-12-11 23:15:58.156+07', '{"changes": [], "sync_id": 1}', 1, 'French', 5, '2025-12-10 18:00:35.657552');


--
-- TOC entry 3903 (class 0 OID 16848)
-- Dependencies: 220
-- Data for Name: payment; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.payment VALUES ('019b0e37-bf88-78c3-a381-28fb2d852cb5', '2025-12-11 23:21:32.228+07', '{"changes": [], "sync_id": 2}', 1, '2.99', 1, 1, 1, 1, '2005-05-25 11:30:37');
INSERT INTO public.payment VALUES ('019b0e37-bf8b-7ed6-89f9-c56b0f80d1c4', '2025-12-11 23:21:32.228+07', '{"changes": [], "sync_id": 2}', 1, '0.99', 1, 2, 2, 1, '2005-05-28 10:35:23');
INSERT INTO public.payment VALUES ('019b0e37-bf8c-71cc-90ce-3eaca1452c7e', '2025-12-11 23:21:32.228+07', '{"changes": [], "sync_id": 2}', 1, '5.99', 1, 3, 3, 2, '2005-06-15 00:54:12');
INSERT INTO public.payment VALUES ('019b0e37-bf8c-721d-a293-ac5b91415b52', '2025-12-11 23:21:32.228+07', '{"changes": [], "sync_id": 2}', 1, '0.99', 2, 4, 4, 2, '2005-06-15 18:02:53');
INSERT INTO public.payment VALUES ('019b0e37-bf8c-7e35-a587-640c5dc228b2', '2025-12-11 23:21:32.228+07', '{"changes": [], "sync_id": 2}', 1, '9.99', 1, 5, 5, 3, '2005-06-15 21:08:46');
INSERT INTO public.payment VALUES ('019b0e37-bf8c-7b01-b1f5-b652ed3553df', '2025-12-11 23:21:32.228+07', '{"changes": [], "sync_id": 2}', 1, '4.99', 1, 6, 6, 3, '2005-06-16 15:18:57');
INSERT INTO public.payment VALUES ('019b0e37-bf8c-7150-83f3-e1f804c113fa', '2025-12-11 23:21:32.228+07', '{"changes": [], "sync_id": 2}', 1, '4.99', 2, 7, 7, 4, '2005-06-17 09:41:12');
INSERT INTO public.payment VALUES ('019b0e37-bf8d-7ac2-a21e-c10b6db3158c', '2025-12-11 23:21:32.228+07', '{"changes": [], "sync_id": 2}', 1, '2.99', 2, 8, 8, 4, '2005-06-18 08:33:28');
INSERT INTO public.payment VALUES ('019b0e37-bf8d-7aff-b4f4-abd4296cd275', '2025-12-11 23:21:32.228+07', '{"changes": [], "sync_id": 2}', 1, '2.99', 1, 9, 9, 5, '2005-06-19 02:50:15');
INSERT INTO public.payment VALUES ('019b0e37-bf8d-77ff-ac99-37efeb2eb38d', '2025-12-11 23:21:32.228+07', '{"changes": [], "sync_id": 2}', 1, '4.99', 1, 10, 10, 5, '2005-06-19 12:15:46');


--
-- TOC entry 3904 (class 0 OID 16849)
-- Dependencies: 221
-- Data for Name: rental; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.rental VALUES ('019b0e37-bf8d-7bc7-870a-37f82c0bfabc', '2025-12-11 23:21:32.234+07', '{"changes": [], "sync_id": 2}', 1, 1, 1, 1, '2025-12-10 18:02:05.211088', '2005-05-24 22:53:30', '2005-05-26 22:04:30', 1);
INSERT INTO public.rental VALUES ('019b0e37-bf90-718d-a577-7e461b78353f', '2025-12-11 23:21:32.234+07', '{"changes": [], "sync_id": 2}', 1, 1, 2, 1, '2025-12-10 18:02:05.211088', '2005-05-24 22:54:33', '2005-05-28 19:40:33', 5);
INSERT INTO public.rental VALUES ('019b0e37-bf91-772e-b545-55de551489fa', '2025-12-11 23:21:32.234+07', '{"changes": [], "sync_id": 2}', 1, 1, 3, 2, '2025-12-10 18:02:05.211088', '2005-05-24 23:03:39', '2005-06-01 22:12:39', 8);
INSERT INTO public.rental VALUES ('019b0e37-bf91-71db-a0d4-da73c1690cdf', '2025-12-11 23:21:32.234+07', '{"changes": [], "sync_id": 2}', 1, 2, 4, 2, '2025-12-10 18:02:05.211088', '2005-05-24 23:04:41', '2005-06-03 01:43:41', 10);
INSERT INTO public.rental VALUES ('019b0e37-bf91-7929-adee-6131fe4ceb71', '2025-12-11 23:21:32.234+07', '{"changes": [], "sync_id": 2}', 1, 1, 5, 3, '2025-12-10 18:02:05.211088', '2005-05-24 23:05:21', '2005-06-02 04:33:21', 13);
INSERT INTO public.rental VALUES ('019b0e37-bf91-73f1-83c3-34c6fb048b6f', '2025-12-11 23:21:32.234+07', '{"changes": [], "sync_id": 2}', 1, 1, 6, 3, '2025-12-10 18:02:05.211088', '2005-05-25 00:00:40', '2005-05-28 00:22:40', 15);
INSERT INTO public.rental VALUES ('019b0e37-bf92-74ac-b6ec-7cfcabe4de74', '2025-12-11 23:21:32.234+07', '{"changes": [], "sync_id": 2}', 1, 2, 7, 4, '2025-12-10 18:02:05.211088', '2005-05-25 00:02:21', '2005-05-30 04:28:21', 18);
INSERT INTO public.rental VALUES ('019b0e37-bf92-7334-9d7b-c80b0db079e9', '2025-12-11 23:21:32.234+07', '{"changes": [], "sync_id": 2}', 1, 2, 8, 4, '2025-12-10 18:02:05.211088', '2005-05-25 01:10:14', '2005-06-03 00:44:14', 20);
INSERT INTO public.rental VALUES ('019b0e37-bf92-75be-8f22-3112ce3007ce', '2025-12-11 23:21:32.234+07', '{"changes": [], "sync_id": 2}', 1, 1, 9, 5, '2025-12-10 18:02:05.211088', '2005-05-25 01:11:24', '2005-05-27 07:01:24', 23);
INSERT INTO public.rental VALUES ('019b0e37-bf92-7d28-af36-be4077ac3e82', '2025-12-11 23:21:32.234+07', '{"changes": [], "sync_id": 2}', 1, 1, 10, 5, '2025-12-10 18:02:05.211088', '2005-05-25 02:05:29', '2005-05-29 20:46:29', 25);


--
-- TOC entry 3907 (class 0 OID 16879)
-- Dependencies: 224
-- Data for Name: staff; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.staff VALUES ('019b0e3b-298a-7a89-a8f9-e2a0070cd876', '2025-12-11 23:25:16.043+07', '{"changes": [], "sync_id": 3}', 1, 'Mike.Hillyer@sakilastaff.com', 1, '8cb2237d0679ca88db6464eac60da96345513964', 1, 1, 'Mike', 'Hillyer', 1, 'Mike', '2025-12-10 18:02:19.903122');
INSERT INTO public.staff VALUES ('019b0e3b-298e-7a3a-9ce1-d6d212255d59', '2025-12-11 23:25:16.043+07', '{"changes": [], "sync_id": 3}', 1, 'Jon.Stephens@sakilastaff.com', 1, '8cb2237d0679ca88db6464eac60da96345513964', 2, 2, 'Jon', 'Stephens', 2, 'Jon', '2025-12-10 18:02:19.903122');


--
-- TOC entry 3898 (class 0 OID 16809)
-- Dependencies: 215
-- Data for Name: store; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.store VALUES ('019b0e32-a7ab-7807-8e96-932e7168519b', '2025-12-11 23:15:58.164+07', '{"changes": [], "sync_id": 1}', 1, 1, 1, 'Downtown Store', '2025-12-10 18:00:35.674318', 1);
INSERT INTO public.store VALUES ('019b0e32-a7b0-700b-9793-e44f5c675c7c', '2025-12-11 23:15:58.164+07', '{"changes": [], "sync_id": 1}', 1, 2, 2, 'Uptown Store', '2025-12-10 18:00:35.674318', 2);


--
-- TOC entry 3916 (class 0 OID 17052)
-- Dependencies: 233
-- Data for Name: bridge_rental_actor; Type: TABLE DATA; Schema: warehouse; Owner: postgres
--



--
-- TOC entry 3911 (class 0 OID 17018)
-- Dependencies: 228
-- Data for Name: dim_actor; Type: TABLE DATA; Schema: warehouse; Owner: postgres
--



--
-- TOC entry 3909 (class 0 OID 17009)
-- Dependencies: 226
-- Data for Name: dim_film; Type: TABLE DATA; Schema: warehouse; Owner: postgres
--



--
-- TOC entry 3913 (class 0 OID 17027)
-- Dependencies: 230
-- Data for Name: dim_store; Type: TABLE DATA; Schema: warehouse; Owner: postgres
--



--
-- TOC entry 3915 (class 0 OID 17036)
-- Dependencies: 232
-- Data for Name: fact_rental; Type: TABLE DATA; Schema: warehouse; Owner: postgres
--



--
-- TOC entry 3928 (class 0 OID 0)
-- Dependencies: 227
-- Name: dim_actor_actor_key_seq; Type: SEQUENCE SET; Schema: warehouse; Owner: postgres
--

SELECT pg_catalog.setval('warehouse.dim_actor_actor_key_seq', 1, false);


--
-- TOC entry 3929 (class 0 OID 0)
-- Dependencies: 225
-- Name: dim_film_film_key_seq; Type: SEQUENCE SET; Schema: warehouse; Owner: postgres
--

SELECT pg_catalog.setval('warehouse.dim_film_film_key_seq', 1, false);


--
-- TOC entry 3930 (class 0 OID 0)
-- Dependencies: 229
-- Name: dim_store_store_key_seq; Type: SEQUENCE SET; Schema: warehouse; Owner: postgres
--

SELECT pg_catalog.setval('warehouse.dim_store_store_key_seq', 1, false);


--
-- TOC entry 3931 (class 0 OID 0)
-- Dependencies: 231
-- Name: fact_rental_rental_key_seq; Type: SEQUENCE SET; Schema: warehouse; Owner: postgres
--

SELECT pg_catalog.setval('warehouse.fact_rental_rental_key_seq', 1, false);


--
-- TOC entry 3749 (class 2606 OID 17056)
-- Name: bridge_rental_actor bridge_rental_actor_pkey; Type: CONSTRAINT; Schema: warehouse; Owner: postgres
--

ALTER TABLE ONLY warehouse.bridge_rental_actor
    ADD CONSTRAINT bridge_rental_actor_pkey PRIMARY KEY (rental_key, actor_key);


--
-- TOC entry 3739 (class 2606 OID 17025)
-- Name: dim_actor dim_actor_actor_id_key; Type: CONSTRAINT; Schema: warehouse; Owner: postgres
--

ALTER TABLE ONLY warehouse.dim_actor
    ADD CONSTRAINT dim_actor_actor_id_key UNIQUE (actor_id);


--
-- TOC entry 3741 (class 2606 OID 17023)
-- Name: dim_actor dim_actor_pkey; Type: CONSTRAINT; Schema: warehouse; Owner: postgres
--

ALTER TABLE ONLY warehouse.dim_actor
    ADD CONSTRAINT dim_actor_pkey PRIMARY KEY (actor_key);


--
-- TOC entry 3735 (class 2606 OID 17016)
-- Name: dim_film dim_film_film_id_key; Type: CONSTRAINT; Schema: warehouse; Owner: postgres
--

ALTER TABLE ONLY warehouse.dim_film
    ADD CONSTRAINT dim_film_film_id_key UNIQUE (film_id);


--
-- TOC entry 3737 (class 2606 OID 17014)
-- Name: dim_film dim_film_pkey; Type: CONSTRAINT; Schema: warehouse; Owner: postgres
--

ALTER TABLE ONLY warehouse.dim_film
    ADD CONSTRAINT dim_film_pkey PRIMARY KEY (film_key);


--
-- TOC entry 3743 (class 2606 OID 17032)
-- Name: dim_store dim_store_pkey; Type: CONSTRAINT; Schema: warehouse; Owner: postgres
--

ALTER TABLE ONLY warehouse.dim_store
    ADD CONSTRAINT dim_store_pkey PRIMARY KEY (store_key);


--
-- TOC entry 3745 (class 2606 OID 17034)
-- Name: dim_store dim_store_store_id_key; Type: CONSTRAINT; Schema: warehouse; Owner: postgres
--

ALTER TABLE ONLY warehouse.dim_store
    ADD CONSTRAINT dim_store_store_id_key UNIQUE (store_id);


--
-- TOC entry 3747 (class 2606 OID 17041)
-- Name: fact_rental fact_rental_pkey; Type: CONSTRAINT; Schema: warehouse; Owner: postgres
--

ALTER TABLE ONLY warehouse.fact_rental
    ADD CONSTRAINT fact_rental_pkey PRIMARY KEY (rental_key);


--
-- TOC entry 3732 (class 1259 OID 16878)
-- Name: idx_extracted_at_actor; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_extracted_at_actor ON public.actor USING btree (_airbyte_extracted_at);


--
-- TOC entry 3726 (class 1259 OID 16835)
-- Name: idx_extracted_at_address; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_extracted_at_address ON public.address USING btree (_airbyte_extracted_at);


--
-- TOC entry 3720 (class 1259 OID 16793)
-- Name: idx_extracted_at_category; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_extracted_at_category ON public.category USING btree (_airbyte_extracted_at);


--
-- TOC entry 3725 (class 1259 OID 16834)
-- Name: idx_extracted_at_city; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_extracted_at_city ON public.city USING btree (_airbyte_extracted_at);


--
-- TOC entry 3727 (class 1259 OID 16846)
-- Name: idx_extracted_at_country; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_extracted_at_country ON public.country USING btree (_airbyte_extracted_at);


--
-- TOC entry 3728 (class 1259 OID 16847)
-- Name: idx_extracted_at_customer; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_extracted_at_customer ON public.customer USING btree (_airbyte_extracted_at);


--
-- TOC entry 3719 (class 1259 OID 16792)
-- Name: idx_extracted_at_film; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_extracted_at_film ON public.film USING btree (_airbyte_extracted_at);


--
-- TOC entry 3731 (class 1259 OID 16877)
-- Name: idx_extracted_at_film_actor; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_extracted_at_film_actor ON public.film_actor USING btree (_airbyte_extracted_at);


--
-- TOC entry 3721 (class 1259 OID 16805)
-- Name: idx_extracted_at_film_category; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_extracted_at_film_category ON public.film_category USING btree (_airbyte_extracted_at);


--
-- TOC entry 3722 (class 1259 OID 16804)
-- Name: idx_extracted_at_inventory; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_extracted_at_inventory ON public.inventory USING btree (_airbyte_extracted_at);


--
-- TOC entry 3723 (class 1259 OID 16816)
-- Name: idx_extracted_at_language; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_extracted_at_language ON public.language USING btree (_airbyte_extracted_at);


--
-- TOC entry 3729 (class 1259 OID 16858)
-- Name: idx_extracted_at_payment; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_extracted_at_payment ON public.payment USING btree (_airbyte_extracted_at);


--
-- TOC entry 3730 (class 1259 OID 16859)
-- Name: idx_extracted_at_rental; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_extracted_at_rental ON public.rental USING btree (_airbyte_extracted_at);


--
-- TOC entry 3733 (class 1259 OID 16884)
-- Name: idx_extracted_at_staff; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_extracted_at_staff ON public.staff USING btree (_airbyte_extracted_at);


--
-- TOC entry 3724 (class 1259 OID 16817)
-- Name: idx_extracted_at_store; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_extracted_at_store ON public.store USING btree (_airbyte_extracted_at);


--
-- TOC entry 3752 (class 2606 OID 17062)
-- Name: bridge_rental_actor bridge_rental_actor_actor_key_fkey; Type: FK CONSTRAINT; Schema: warehouse; Owner: postgres
--

ALTER TABLE ONLY warehouse.bridge_rental_actor
    ADD CONSTRAINT bridge_rental_actor_actor_key_fkey FOREIGN KEY (actor_key) REFERENCES warehouse.dim_actor(actor_key);


--
-- TOC entry 3753 (class 2606 OID 17057)
-- Name: bridge_rental_actor bridge_rental_actor_rental_key_fkey; Type: FK CONSTRAINT; Schema: warehouse; Owner: postgres
--

ALTER TABLE ONLY warehouse.bridge_rental_actor
    ADD CONSTRAINT bridge_rental_actor_rental_key_fkey FOREIGN KEY (rental_key) REFERENCES warehouse.fact_rental(rental_key);


--
-- TOC entry 3750 (class 2606 OID 17042)
-- Name: fact_rental fact_rental_film_key_fkey; Type: FK CONSTRAINT; Schema: warehouse; Owner: postgres
--

ALTER TABLE ONLY warehouse.fact_rental
    ADD CONSTRAINT fact_rental_film_key_fkey FOREIGN KEY (film_key) REFERENCES warehouse.dim_film(film_key);


--
-- TOC entry 3751 (class 2606 OID 17047)
-- Name: fact_rental fact_rental_store_key_fkey; Type: FK CONSTRAINT; Schema: warehouse; Owner: postgres
--

ALTER TABLE ONLY warehouse.fact_rental
    ADD CONSTRAINT fact_rental_store_key_fkey FOREIGN KEY (store_key) REFERENCES warehouse.dim_store(store_key);


--
-- TOC entry 3923 (class 0 OID 0)
-- Dependencies: 4
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: bobkunanda
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;
GRANT ALL ON SCHEMA public TO PUBLIC;


-- Completed on 2025-12-12 07:19:03 WIB

--
-- PostgreSQL database dump complete
--

\unrestrict xWLEUIdZmiL1M2SIbxbrTZHb3BX8kc6sjibAAtftceSLLld7rwCfa8mEapVM2Q4

