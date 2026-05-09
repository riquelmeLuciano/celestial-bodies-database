--
-- PostgreSQL database dump
--

\restrict 9D838rq6aGp8In7xzA5eIQ8VmCaTVfC5I6iVwhqFmla1nPaLOrwocjDdIDjputr

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

-- Started on 2026-05-09 13:22:52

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
-- TOC entry 226 (class 1259 OID 213561)
-- Name: asteroid; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(50) NOT NULL,
    diameter_km numeric,
    is_dangerous boolean
);


ALTER TABLE public.asteroid OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 213560)
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNER TO postgres;

--
-- TOC entry 4849 (class 0 OID 0)
-- Dependencies: 225
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- TOC entry 218 (class 1259 OID 213506)
-- Name: galaxy; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    age_in_millions_of_years integer,
    has_life boolean
);


ALTER TABLE public.galaxy OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 213505)
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNER TO postgres;

--
-- TOC entry 4850 (class 0 OID 0)
-- Dependencies: 217
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- TOC entry 224 (class 1259 OID 213547)
-- Name: moon; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    planet_id integer NOT NULL,
    age_in_millions_of_years integer,
    is_spherical boolean
);


ALTER TABLE public.moon OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 213546)
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.moon_moon_id_seq OWNER TO postgres;

--
-- TOC entry 4851 (class 0 OID 0)
-- Dependencies: 223
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- TOC entry 222 (class 1259 OID 213531)
-- Name: planet; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(30),
    distance_from_earth numeric,
    has_life boolean
);


ALTER TABLE public.planet OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 213530)
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.planet_planet_id_seq OWNER TO postgres;

--
-- TOC entry 4852 (class 0 OID 0)
-- Dependencies: 221
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- TOC entry 220 (class 1259 OID 213517)
-- Name: star; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_id integer NOT NULL,
    age_in_millions_of_years integer,
    is_spherical boolean
);


ALTER TABLE public.star OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 213516)
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.star_star_id_seq OWNER TO postgres;

--
-- TOC entry 4853 (class 0 OID 0)
-- Dependencies: 219
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- TOC entry 4665 (class 2604 OID 213564)
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


--
-- TOC entry 4661 (class 2604 OID 213509)
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- TOC entry 4664 (class 2604 OID 213550)
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- TOC entry 4663 (class 2604 OID 213534)
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- TOC entry 4662 (class 2604 OID 213520)
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- TOC entry 4843 (class 0 OID 213561)
-- Dependencies: 226
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 4835 (class 0 OID 213506)
-- Dependencies: 218
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our galaxy', 13600, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest spiral galaxy', 10000, false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Small spiral galaxy', 12000, false);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Famous spiral galaxy', 11000, false);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Bright galaxy', 9000, false);
INSERT INTO public.galaxy VALUES (6, 'Black Eye', 'Galaxy with dark band', 8000, false);


--
-- TOC entry 4841 (class 0 OID 213547)
-- Dependencies: 224
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.moon VALUES (1, 'Moon', 1, 4500, true);
INSERT INTO public.moon VALUES (2, 'Phobos', 2, 4300, true);
INSERT INTO public.moon VALUES (3, 'Deimos', 2, 4300, true);
INSERT INTO public.moon VALUES (4, 'Europa', 4, 4000, true);
INSERT INTO public.moon VALUES (5, 'Ganymede', 4, 4000, true);
INSERT INTO public.moon VALUES (6, 'Callisto', 4, 4000, true);
INSERT INTO public.moon VALUES (7, 'Io', 4, 4000, true);
INSERT INTO public.moon VALUES (8, 'Titan', 5, 4000, true);
INSERT INTO public.moon VALUES (9, 'Rhea', 5, 4000, true);
INSERT INTO public.moon VALUES (10, 'Iapetus', 5, 4000, true);
INSERT INTO public.moon VALUES (11, 'Dione', 5, 4000, true);
INSERT INTO public.moon VALUES (12, 'Tethys', 5, 4000, true);
INSERT INTO public.moon VALUES (13, 'Enceladus', 5, 4000, true);
INSERT INTO public.moon VALUES (14, 'Miranda', 8, 4000, true);
INSERT INTO public.moon VALUES (15, 'Ariel', 8, 4000, true);
INSERT INTO public.moon VALUES (16, 'Umbriel', 8, 4000, true);
INSERT INTO public.moon VALUES (17, 'Triton', 6, 4000, true);
INSERT INTO public.moon VALUES (18, 'Proteus', 6, 4000, true);
INSERT INTO public.moon VALUES (19, 'Nereid', 6, 4000, true);
INSERT INTO public.moon VALUES (20, 'Larissa', 6, 4000, true);


--
-- TOC entry 4839 (class 0 OID 213531)
-- Dependencies: 222
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.planet VALUES (1, 'Earth', 1, 'Terrestrial', 0, true);
INSERT INTO public.planet VALUES (2, 'Mars', 1, 'Terrestrial', 225, false);
INSERT INTO public.planet VALUES (3, 'Venus', 1, 'Terrestrial', 261, false);
INSERT INTO public.planet VALUES (4, 'Jupiter', 1, 'Gas Giant', 588, false);
INSERT INTO public.planet VALUES (5, 'Saturn', 1, 'Gas Giant', 1200, false);
INSERT INTO public.planet VALUES (6, 'Neptune', 1, 'Ice Giant', 4300, false);
INSERT INTO public.planet VALUES (7, 'Mercury', 1, 'Terrestrial', 77, false);
INSERT INTO public.planet VALUES (8, 'Uranus', 1, 'Ice Giant', 2600, false);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', 2, 'Exoplanet', 600, false);
INSERT INTO public.planet VALUES (10, 'Proxima b', 3, 'Exoplanet', 4.2, false);
INSERT INTO public.planet VALUES (11, 'Gliese 581g', 4, 'Exoplanet', 20, false);
INSERT INTO public.planet VALUES (12, 'HD 209458 b', 5, 'Gas Giant', 159, false);


--
-- TOC entry 4837 (class 0 OID 213517)
-- Dependencies: 220
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 4600, true);
INSERT INTO public.star VALUES (2, 'Sirius', 1, 300, true);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 2, 1000, true);
INSERT INTO public.star VALUES (4, 'Rigel', 2, 800, true);
INSERT INTO public.star VALUES (5, 'Polaris', 3, 700, true);
INSERT INTO public.star VALUES (6, 'Vega', 4, 500, true);


--
-- TOC entry 4854 (class 0 OID 0)
-- Dependencies: 225
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 1, false);


--
-- TOC entry 4855 (class 0 OID 0)
-- Dependencies: 217
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- TOC entry 4856 (class 0 OID 0)
-- Dependencies: 223
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- TOC entry 4857 (class 0 OID 0)
-- Dependencies: 221
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- TOC entry 4858 (class 0 OID 0)
-- Dependencies: 219
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- TOC entry 4683 (class 2606 OID 213570)
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- TOC entry 4685 (class 2606 OID 213568)
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


--
-- TOC entry 4667 (class 2606 OID 213515)
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- TOC entry 4669 (class 2606 OID 213513)
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- TOC entry 4679 (class 2606 OID 213554)
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- TOC entry 4681 (class 2606 OID 213552)
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- TOC entry 4675 (class 2606 OID 213540)
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- TOC entry 4677 (class 2606 OID 213538)
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- TOC entry 4671 (class 2606 OID 213524)
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- TOC entry 4673 (class 2606 OID 213522)
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- TOC entry 4688 (class 2606 OID 213555)
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- TOC entry 4687 (class 2606 OID 213541)
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- TOC entry 4686 (class 2606 OID 213525)
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


-- Completed on 2026-05-09 13:22:52

--
-- PostgreSQL database dump complete
--

\unrestrict 9D838rq6aGp8In7xzA5eIQ8VmCaTVfC5I6iVwhqFmla1nPaLOrwocjDdIDjputr

