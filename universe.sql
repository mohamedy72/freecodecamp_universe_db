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
-- Name: discovery; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.discovery (
    discovery_id integer NOT NULL,
    object_type character varying(50) NOT NULL,
    object_id integer NOT NULL,
    name character varying(200) NOT NULL,
    discovery_year integer
);


ALTER TABLE public.discovery OWNER TO freecodecamp;

--
-- Name: discovery_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.discovery_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.discovery_id_seq OWNER TO freecodecamp;

--
-- Name: discovery_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.discovery_id_seq OWNED BY public.discovery.discovery_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    has_active_nucleus boolean,
    galaxy_type character varying(50),
    distance_mly integer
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
    name character varying(50) NOT NULL,
    description text,
    planet_id integer,
    radius_km integer,
    orbital_period_days integer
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
    name character varying(50) NOT NULL,
    description text,
    surface_temp integer,
    is_habitable boolean,
    star_id integer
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
    name character varying(50) NOT NULL,
    description text,
    effective_temp integer,
    solar_luminosity numeric(12,6),
    galaxy_id integer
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
-- Name: discovery discovery_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery ALTER COLUMN discovery_id SET DEFAULT nextval('public.discovery_id_seq'::regclass);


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
-- Data for Name: discovery; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.discovery VALUES (1, 'galaxy', 2, 'Abd al-Rahman al-Sufi', 964);
INSERT INTO public.discovery VALUES (2, 'star', 3, 'Ancient astronomers', NULL);
INSERT INTO public.discovery VALUES (3, 'planet', 9, 'ESO Observatory', 2016);
INSERT INTO public.discovery VALUES (4, 'moon', 1, 'Galileo Galilei', 1610);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Home galaxy containing our solar system', false, 'Spiral', 0);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major galaxy to the Milky Way', false, 'Spiral', 3);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Small spiral galaxy in the Local Group', false, 'Spiral', 3);
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 'Giant elliptical galaxy with a supermassive black hole', true, 'Elliptical', 53);
INSERT INTO public.galaxy VALUES (5, 'Sombrero Galaxy', 'Galaxy with a bright nucleus and dust lane', true, 'Spiral', 31);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'Satellite galaxy of the Milky Way', false, 'Irregular', 0);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth’s only natural satellite', 3, 1737, 27);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Larger moon of Mars', 4, 11, 0);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Smaller moon of Mars', 4, 6, 1);
INSERT INTO public.moon VALUES (4, 'Io', 'Volcanically active moon', 5, 1821, 2);
INSERT INTO public.moon VALUES (5, 'Europa', 'Icy moon with subsurface ocean', 5, 1560, 4);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon in the solar system', 5, 2634, 7);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Heavily cratered moon', 5, 2410, 17);
INSERT INTO public.moon VALUES (8, 'Titan', 'Moon with thick atmosphere', 6, 2575, 16);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Ice-covered moon with geysers', 6, 252, 1);
INSERT INTO public.moon VALUES (10, 'Rhea', 'Second-largest moon of Saturn', 6, 764, 5);
INSERT INTO public.moon VALUES (11, 'Dione', 'Icy moon of Saturn', 6, 561, 3);
INSERT INTO public.moon VALUES (12, 'Miranda', 'Moon with extreme terrain', 7, 235, 1);
INSERT INTO public.moon VALUES (13, 'Ariel', 'Bright icy moon', 7, 578, 3);
INSERT INTO public.moon VALUES (14, 'Umbriel', 'Dark icy moon', 7, 585, 4);
INSERT INTO public.moon VALUES (15, 'Triton', 'Retrograde moon of Neptune', 8, 1353, 6);
INSERT INTO public.moon VALUES (16, 'Nereid', 'Highly eccentric orbit moon', 8, 170, 360);
INSERT INTO public.moon VALUES (17, 'Proxima b I', 'Hypothetical moon', 9, 900, 12);
INSERT INTO public.moon VALUES (18, 'Kepler-22b I', 'Possible exomoon', 10, 1100, 20);
INSERT INTO public.moon VALUES (19, 'Rigel b I', 'Gas giant moon', 12, 2000, 30);
INSERT INTO public.moon VALUES (20, 'Rigel b II', 'Outer icy moon', 12, 1500, 55);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Small rocky planet closest to the Sun', 167, false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Hot planet with thick atmosphere', 464, false, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Only known planet with life', 15, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Cold desert planet', -65, false, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas giant with strong gravity', -110, false, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas giant with prominent rings', -140, false, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant with extreme tilt', -195, false, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Cold windy ice giant', -200, false, 1);
INSERT INTO public.planet VALUES (9, 'Proxima b', 'Exoplanet in habitable zone', -39, true, 2);
INSERT INTO public.planet VALUES (10, 'Kepler-22b', 'Potentially ocean-covered exoplanet', 22, true, 3);
INSERT INTO public.planet VALUES (11, 'HD 209458 b', 'Hot Jupiter exoplanet', 1000, false, 3);
INSERT INTO public.planet VALUES (12, 'Rigel b', 'Hypothetical gas giant', -120, false, 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'G-type main-sequence star', 5778, 1.000000, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Red dwarf closest to the Sun', 3042, 0.001700, 1);
INSERT INTO public.star VALUES (3, 'Sirius A', 'Brightest star in Earth’s night sky', 9940, 25.400000, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'Red supergiant star', 3500, 126000.000000, 1);
INSERT INTO public.star VALUES (5, 'Rigel', 'Blue supergiant star', 12100, 120000.000000, 1);
INSERT INTO public.star VALUES (6, 'Alpha Andromedae', 'Bright binary star system', 13800, 200.000000, 2);


--
-- Name: discovery_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.discovery_id_seq', 4, true);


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
-- Name: discovery discovery_object_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery
    ADD CONSTRAINT discovery_object_id_key UNIQUE (object_id);


--
-- Name: discovery discovery_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery
    ADD CONSTRAINT discovery_pkey PRIMARY KEY (discovery_id);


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

