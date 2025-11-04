--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(100) NOT NULL,
    composition text,
    diameter_km bigint NOT NULL,
    near_earth boolean DEFAULT false NOT NULL,
    mass numeric(30,6)
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    type character varying(50) NOT NULL,
    num_stars bigint NOT NULL,
    distance_from_earth numeric(12,2) NOT NULL,
    has_supermassive_blackhole boolean DEFAULT true
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    radius_km bigint NOT NULL,
    has_atmosphere boolean DEFAULT false NOT NULL,
    surface_type character varying(50),
    discovery_year integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    is_habitable boolean DEFAULT false NOT NULL,
    mass numeric(12,6),
    diameter_km bigint NOT NULL,
    description text
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    spectral_type character varying(10) NOT NULL,
    mass numeric(10,5) NOT NULL,
    age_million_years integer NOT NULL,
    is_variable boolean DEFAULT false
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 'Rock and ice', 946, true, 939300000000000000000.000000);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 'Basaltic rock', 525, false, 259076000000000000000.000000);
INSERT INTO public.asteroid VALUES (3, 'Pallas', 'Rocky', 512, false, 211000000000000000000.000000);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy', 'Barred Spiral', 250000000000, 0.00, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest large spiral neighbor', 'Spiral', 1000000000000, 2537000.00, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Small spiral', 'Spiral', 40000000000, 2730000.00, false);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Bright bulge and dust lane', 'Elliptical', 80000000000, 29000000.00, true);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Face-on spiral galaxy', 'Spiral', 160000000000, 23000000.00, true);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'Satellite of Milky Way', 'Irregular', 30000000000, 163000.00, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 1737, false, 'rocky', -4000);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 11, false, 'rocky', 1877);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 6, false, 'rocky', 1877);
INSERT INTO public.moon VALUES (4, 'Io', 5, 1821, false, 'volcanic', 1610);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 1560, false, 'icy', 1610);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 2634, false, 'icy', 1610);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 2410, false, 'icy', 1610);
INSERT INTO public.moon VALUES (8, 'Titan', 6, 2576, true, 'icy', 1655);
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, 252, false, 'icy', 1789);
INSERT INTO public.moon VALUES (10, 'Mimas', 6, 198, false, 'icy', 1789);
INSERT INTO public.moon VALUES (11, 'Tethys', 6, 531, false, 'icy', 1684);
INSERT INTO public.moon VALUES (12, 'Rhea', 6, 764, false, 'icy', 1672);
INSERT INTO public.moon VALUES (13, 'Iapetus', 6, 734, false, 'icy', 1671);
INSERT INTO public.moon VALUES (14, 'Miranda', 7, 235, false, 'icy', 1948);
INSERT INTO public.moon VALUES (15, 'Ariel', 7, 579, false, 'icy', 1851);
INSERT INTO public.moon VALUES (16, 'Umbriel', 7, 584, false, 'icy', 1851);
INSERT INTO public.moon VALUES (17, 'Triton', 8, 1353, true, 'icy', 1846);
INSERT INTO public.moon VALUES (18, 'Charon', 12, 606, false, 'rocky', 1978);
INSERT INTO public.moon VALUES (19, 'Kepler-22b-moon1', 10, 3000, false, 'unknown', 2011);
INSERT INTO public.moon VALUES (20, 'Proxima-b-moon1', 9, 1500, false, 'unknown', 2016);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, false, 0.330000, 4879, 'Closest to Sun');
INSERT INTO public.planet VALUES (2, 'Venus', 1, false, 4.870000, 12104, 'Thick toxic atmosphere');
INSERT INTO public.planet VALUES (3, 'Earth', 1, true, 5.972000, 12742, 'Only known life-bearing planet');
INSERT INTO public.planet VALUES (4, 'Mars', 1, false, 0.641710, 6779, 'Red planet');
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, false, 1898.000000, 139820, 'Gas giant');
INSERT INTO public.planet VALUES (6, 'Saturn', 1, false, 568.340000, 116460, 'Rings');
INSERT INTO public.planet VALUES (7, 'Uranus', 1, false, 86.810000, 50724, 'Ice giant');
INSERT INTO public.planet VALUES (8, 'Neptune', 1, false, 102.410000, 49244, 'Farthest giant in Solar System');
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, false, 1.270000, 12000, 'Exoplanet around Proxima');
INSERT INTO public.planet VALUES (10, 'Kepler-22b', 3, false, 36.000000, 25000, 'Confirmed exoplanet');
INSERT INTO public.planet VALUES (11, 'HD209458b', 5, false, 220.000000, 142984, 'Hot Jupiter');
INSERT INTO public.planet VALUES (12, 'Gliese 581 c', 2, false, 5.500000, 11000, 'Candidate exoplanet');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G2V', 1.00000, 4600, false);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'M5.5V', 0.12210, 4500, true);
INSERT INTO public.star VALUES (3, 'Sirius', 1, 'A1V', 2.06300, 200, false);
INSERT INTO public.star VALUES (4, 'Vega', 1, 'A0V', 2.13500, 455, false);
INSERT INTO public.star VALUES (5, 'Rigel', 2, 'B8Ia', 21.00000, 8, true);
INSERT INTO public.star VALUES (6, 'Betelgeuse', 2, 'M1-2Ia-Iab', 11.60000, 8, true);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

