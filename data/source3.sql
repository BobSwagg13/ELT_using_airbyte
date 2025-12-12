--
-- PostgreSQL database dump
--

-- Dumped from database version 17.4
-- Dumped by pg_dump version 17.4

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
-- Name: actor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.actor (
    actor_id integer NOT NULL,
    first_name character varying(45) NOT NULL,
    last_name character varying(45) NOT NULL,
    birth_year integer,
    nationality character varying(50),
    gender_full character varying(10) NOT NULL,
    last_update timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.actor OWNER TO postgres;

--
-- Name: actor_actor_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.actor_actor_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.actor_actor_id_seq OWNER TO postgres;

--
-- Name: actor_actor_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.actor_actor_id_seq OWNED BY public.actor.actor_id;


--
-- Name: film_actor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.film_actor (
    actor_id integer NOT NULL,
    film_id integer NOT NULL,
    last_update timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.film_actor OWNER TO postgres;

--
-- Name: staff; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.staff (
    staff_id integer NOT NULL,
    first_name character varying(45) NOT NULL,
    last_name character varying(45) NOT NULL,
    address_id integer NOT NULL,
    email character varying(50),
    store_id integer NOT NULL,
    active integer NOT NULL,
    username character varying(16) NOT NULL,
    password character varying(40),
    last_update timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.staff OWNER TO postgres;

--
-- Name: staff_staff_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.staff_staff_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.staff_staff_id_seq OWNER TO postgres;

--
-- Name: staff_staff_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.staff_staff_id_seq OWNED BY public.staff.staff_id;


--
-- Name: actor actor_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.actor ALTER COLUMN actor_id SET DEFAULT nextval('public.actor_actor_id_seq'::regclass);


--
-- Name: staff staff_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.staff ALTER COLUMN staff_id SET DEFAULT nextval('public.staff_staff_id_seq'::regclass);


--
-- Data for Name: actor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.actor (actor_id, first_name, last_name, birth_year, nationality, gender_full, last_update) FROM stdin;
1	PENELOPE	GUINESS	1970	American	Female	2025-12-10 18:02:19.908148
2	NICK	WAHLBERG	1965	British	Male	2025-12-10 18:02:19.908148
3	ED	CHASE	1972	Canadian	Male	2025-12-10 18:02:19.908148
4	JENNIFER	DAVIS	1968	American	Female	2025-12-10 18:02:19.908148
5	JOHNNY	LOLLOBRIGIDA	1975	Australian	Male	2025-12-10 18:02:19.908148
6	BETTE	NICHOLSON	1963	French	Female	2025-12-10 18:02:19.908148
7	GRACE	MOSTEL	1971	German	Female	2025-12-10 18:02:19.908148
8	MATTHEW	JOHANSSON	1969	Italian	Male	2025-12-10 18:02:19.908148
9	JOE	SWANK	1974	Spanish	Male	2025-12-10 18:02:19.908148
10	CHRISTIAN	GABLE	1967	American	Male	2025-12-10 18:02:19.908148
\.


--
-- Data for Name: film_actor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.film_actor (actor_id, film_id, last_update) FROM stdin;
1	1	2025-12-10 18:02:19.990485
10	1	2025-12-10 18:02:19.990485
1	2	2025-12-10 18:02:19.990485
2	2	2025-12-10 18:02:19.990485
3	2	2025-12-10 18:02:19.990485
1	3	2025-12-10 18:02:19.990485
2	3	2025-12-10 18:02:19.990485
3	3	2025-12-10 18:02:19.990485
4	3	2025-12-10 18:02:19.990485
1	4	2025-12-10 18:02:19.990485
4	4	2025-12-10 18:02:19.990485
5	4	2025-12-10 18:02:19.990485
1	5	2025-12-10 18:02:19.990485
4	5	2025-12-10 18:02:19.990485
6	5	2025-12-10 18:02:19.990485
7	5	2025-12-10 18:02:19.990485
1	6	2025-12-10 18:02:19.990485
2	6	2025-12-10 18:02:19.990485
5	6	2025-12-10 18:02:19.990485
7	6	2025-12-10 18:02:19.990485
8	7	2025-12-10 18:02:19.990485
9	7	2025-12-10 18:02:19.990485
8	8	2025-12-10 18:02:19.990485
9	8	2025-12-10 18:02:19.990485
10	8	2025-12-10 18:02:19.990485
6	9	2025-12-10 18:02:19.990485
7	9	2025-12-10 18:02:19.990485
5	10	2025-12-10 18:02:19.990485
9	10	2025-12-10 18:02:19.990485
10	10	2025-12-10 18:02:19.990485
\.


--
-- Data for Name: staff; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.staff (staff_id, first_name, last_name, address_id, email, store_id, active, username, password, last_update) FROM stdin;
1	Mike	Hillyer	1	Mike.Hillyer@sakilastaff.com	1	1	Mike	8cb2237d0679ca88db6464eac60da96345513964	2025-12-10 18:02:19.903122
2	Jon	Stephens	2	Jon.Stephens@sakilastaff.com	2	1	Jon	8cb2237d0679ca88db6464eac60da96345513964	2025-12-10 18:02:19.903122
\.


--
-- Name: actor_actor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.actor_actor_id_seq', 1, false);


--
-- Name: staff_staff_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.staff_staff_id_seq', 1, false);


--
-- Name: actor actor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.actor
    ADD CONSTRAINT actor_pkey PRIMARY KEY (actor_id);


--
-- Name: film_actor film_actor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.film_actor
    ADD CONSTRAINT film_actor_pkey PRIMARY KEY (actor_id, film_id);


--
-- Name: staff staff_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.staff
    ADD CONSTRAINT staff_pkey PRIMARY KEY (staff_id);


--
-- Name: film_actor film_actor_actor_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.film_actor
    ADD CONSTRAINT film_actor_actor_id_fkey FOREIGN KEY (actor_id) REFERENCES public.actor(actor_id);


--
-- PostgreSQL database dump complete
--

