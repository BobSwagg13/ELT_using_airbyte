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
-- Name: category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.category (
    category_id integer NOT NULL,
    name character varying(25) NOT NULL,
    last_update timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.category OWNER TO postgres;

--
-- Name: category_category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.category_category_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.category_category_id_seq OWNER TO postgres;

--
-- Name: category_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.category_category_id_seq OWNED BY public.category.category_id;


--
-- Name: film; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.film (
    film_id integer NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    release_year character varying(4),
    language_id integer NOT NULL,
    rental_duration integer DEFAULT 3,
    rental_rate numeric(4,2) DEFAULT 4.99,
    length integer,
    replacement_cost numeric(5,2) DEFAULT 19.99,
    rating character varying(10),
    special_features text,
    last_update timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.film OWNER TO postgres;

--
-- Name: film_category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.film_category (
    film_id integer NOT NULL,
    category_id integer NOT NULL,
    last_update timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.film_category OWNER TO postgres;

--
-- Name: film_film_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.film_film_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.film_film_id_seq OWNER TO postgres;

--
-- Name: film_film_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.film_film_id_seq OWNED BY public.film.film_id;


--
-- Name: inventory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inventory (
    inventory_id integer NOT NULL,
    film_id integer NOT NULL,
    store_id integer NOT NULL,
    last_update timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.inventory OWNER TO postgres;

--
-- Name: inventory_inventory_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.inventory_inventory_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.inventory_inventory_id_seq OWNER TO postgres;

--
-- Name: inventory_inventory_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.inventory_inventory_id_seq OWNED BY public.inventory.inventory_id;


--
-- Name: language; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.language (
    language_id integer NOT NULL,
    name character varying(20) NOT NULL,
    last_update timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.language OWNER TO postgres;

--
-- Name: language_language_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.language_language_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.language_language_id_seq OWNER TO postgres;

--
-- Name: language_language_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.language_language_id_seq OWNED BY public.language.language_id;


--
-- Name: store; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.store (
    store_id integer NOT NULL,
    store_name character varying(50) NOT NULL,
    manager_staff_id integer NOT NULL,
    address_id integer NOT NULL,
    last_update timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.store OWNER TO postgres;

--
-- Name: store_store_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.store_store_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.store_store_id_seq OWNER TO postgres;

--
-- Name: store_store_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.store_store_id_seq OWNED BY public.store.store_id;


--
-- Name: category category_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category ALTER COLUMN category_id SET DEFAULT nextval('public.category_category_id_seq'::regclass);


--
-- Name: film film_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.film ALTER COLUMN film_id SET DEFAULT nextval('public.film_film_id_seq'::regclass);


--
-- Name: inventory inventory_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory ALTER COLUMN inventory_id SET DEFAULT nextval('public.inventory_inventory_id_seq'::regclass);


--
-- Name: language language_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.language ALTER COLUMN language_id SET DEFAULT nextval('public.language_language_id_seq'::regclass);


--
-- Name: store store_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store ALTER COLUMN store_id SET DEFAULT nextval('public.store_store_id_seq'::regclass);


--
-- Data for Name: category; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.category (category_id, name, last_update) FROM stdin;
1	Action	2025-12-10 18:00:35.662883
2	Animation	2025-12-10 18:00:35.662883
3	Comedy	2025-12-10 18:00:35.662883
4	Drama	2025-12-10 18:00:35.662883
5	Horror	2025-12-10 18:00:35.662883
6	Documentary	2025-12-10 18:00:35.662883
7	Sci-Fi	2025-12-10 18:00:35.662883
8	Family	2025-12-10 18:00:35.662883
9	Romance	2025-12-10 18:00:35.662883
10	Thriller	2025-12-10 18:00:35.662883
\.


--
-- Data for Name: film; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.film (film_id, title, description, release_year, language_id, rental_duration, rental_rate, length, replacement_cost, rating, special_features, last_update) FROM stdin;
1	ACADEMY DINOSAUR	Epic Drama of a Feminist And a Mad Scientist	2006	1	6	0.99	86	20.99	PG	Deleted Scenes,Behind the Scenes	2025-12-10 18:00:35.667757
2	ACE GOLDFINGER	Astounding Epistle of a Database Administrator	2006	1	3	4.99	48	12.99	G	Trailers,Deleted Scenes	2025-12-10 18:00:35.667757
3	ADAPTATION HOLES	Astounding Reflection of a Lumberjack	2006	1	7	2.99	50	18.99	NC17	Trailers,Deleted Scenes	2025-12-10 18:00:35.667757
4	AFFAIR PREJUDICE	Fanciful Documentary of a Frisbee	2006	1	5	2.99	117	26.99	G	Commentaries,Behind the Scenes	2025-12-10 18:00:35.667757
5	AFRICAN EGG	Fast-Paced Documentary of a Pastry Chef	2006	1	6	2.99	130	22.99	G	Deleted Scenes	2025-12-10 18:00:35.667757
6	AGENT TRUMAN	Intrepid Panorama of a Robot And a Boy	2006	1	3	2.99	169	17.99	PG	Deleted Scenes	2025-12-10 18:00:35.667757
7	AIRPLANE SIERRA	Touching Saga of a Hunter And a Butler	2006	1	6	4.99	62	28.99	PG13	Trailers,Deleted Scenes	2025-12-10 18:00:35.667757
8	AIRPORT POLLOCK	Epic Tale of a Moose And a Girl	2006	1	6	4.99	54	15.99	R	Trailers	2025-12-10 18:00:35.667757
9	ALABAMA DEVIL	Thoughtful Panorama of a Database Administrator	2006	1	3	2.99	114	21.99	PG13	Trailers,Deleted Scenes	2025-12-10 18:00:35.667757
10	ALADDIN CALENDAR	Action-Packed Tale of a Man And a Lumberjack	2006	1	6	4.99	63	24.99	NC17	Trailers,Deleted Scenes	2025-12-10 18:00:35.667757
\.


--
-- Data for Name: film_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.film_category (film_id, category_id, last_update) FROM stdin;
1	6	2025-12-10 18:00:35.671489
2	5	2025-12-10 18:00:35.671489
3	6	2025-12-10 18:00:35.671489
4	5	2025-12-10 18:00:35.671489
5	8	2025-12-10 18:00:35.671489
6	1	2025-12-10 18:00:35.671489
7	3	2025-12-10 18:00:35.671489
8	5	2025-12-10 18:00:35.671489
9	5	2025-12-10 18:00:35.671489
10	1	2025-12-10 18:00:35.671489
\.


--
-- Data for Name: inventory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inventory (inventory_id, film_id, store_id, last_update) FROM stdin;
1	1	1	2025-12-10 18:00:37.230355
2	1	1	2025-12-10 18:00:37.230355
3	1	2	2025-12-10 18:00:37.230355
4	1	2	2025-12-10 18:00:37.230355
5	2	1	2025-12-10 18:00:37.230355
6	2	1	2025-12-10 18:00:37.230355
7	2	2	2025-12-10 18:00:37.230355
8	3	1	2025-12-10 18:00:37.230355
9	3	2	2025-12-10 18:00:37.230355
10	4	1	2025-12-10 18:00:37.230355
11	4	1	2025-12-10 18:00:37.230355
12	4	2	2025-12-10 18:00:37.230355
13	5	1	2025-12-10 18:00:37.230355
14	5	2	2025-12-10 18:00:37.230355
15	6	1	2025-12-10 18:00:37.230355
16	6	1	2025-12-10 18:00:37.230355
17	6	2	2025-12-10 18:00:37.230355
18	7	1	2025-12-10 18:00:37.230355
19	7	2	2025-12-10 18:00:37.230355
20	8	1	2025-12-10 18:00:37.230355
21	8	1	2025-12-10 18:00:37.230355
22	8	2	2025-12-10 18:00:37.230355
23	9	1	2025-12-10 18:00:37.230355
24	9	2	2025-12-10 18:00:37.230355
25	10	1	2025-12-10 18:00:37.230355
26	10	2	2025-12-10 18:00:37.230355
\.


--
-- Data for Name: language; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.language (language_id, name, last_update) FROM stdin;
1	English	2025-12-10 18:00:35.657552
2	Italian	2025-12-10 18:00:35.657552
3	Japanese	2025-12-10 18:00:35.657552
4	Mandarin	2025-12-10 18:00:35.657552
5	French	2025-12-10 18:00:35.657552
\.


--
-- Data for Name: store; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.store (store_id, store_name, manager_staff_id, address_id, last_update) FROM stdin;
1	Downtown Store	1	1	2025-12-10 18:00:35.674318
2	Uptown Store	2	2	2025-12-10 18:00:35.674318
\.


--
-- Name: category_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.category_category_id_seq', 1, false);


--
-- Name: film_film_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.film_film_id_seq', 1, false);


--
-- Name: inventory_inventory_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.inventory_inventory_id_seq', 1, false);


--
-- Name: language_language_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.language_language_id_seq', 1, false);


--
-- Name: store_store_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.store_store_id_seq', 1, false);


--
-- Name: category category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category
    ADD CONSTRAINT category_pkey PRIMARY KEY (category_id);


--
-- Name: film_category film_category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.film_category
    ADD CONSTRAINT film_category_pkey PRIMARY KEY (film_id, category_id);


--
-- Name: film film_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.film
    ADD CONSTRAINT film_pkey PRIMARY KEY (film_id);


--
-- Name: inventory inventory_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT inventory_pkey PRIMARY KEY (inventory_id);


--
-- Name: language language_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.language
    ADD CONSTRAINT language_pkey PRIMARY KEY (language_id);


--
-- Name: store store_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store
    ADD CONSTRAINT store_pkey PRIMARY KEY (store_id);


--
-- Name: film_category film_category_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.film_category
    ADD CONSTRAINT film_category_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.category(category_id);


--
-- Name: film_category film_category_film_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.film_category
    ADD CONSTRAINT film_category_film_id_fkey FOREIGN KEY (film_id) REFERENCES public.film(film_id);


--
-- Name: film film_language_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.film
    ADD CONSTRAINT film_language_id_fkey FOREIGN KEY (language_id) REFERENCES public.language(language_id);


--
-- Name: inventory inventory_film_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT inventory_film_id_fkey FOREIGN KEY (film_id) REFERENCES public.film(film_id);


--
-- Name: inventory inventory_store_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT inventory_store_id_fkey FOREIGN KEY (store_id) REFERENCES public.store(store_id);


--
-- PostgreSQL database dump complete
--

